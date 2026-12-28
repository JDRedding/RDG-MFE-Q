       >>SOURCE FORMAT FREE
identification division.
program-id. RDGMFEQ.

environment division.
configuration section.
repository.
    function all intrinsic.

data division.
working-storage section.

*> E = (M, F, counter-M, counter-F).
*> MF and counter-MF are internally reciprocal.
*> The two complete pairs are inversely coupled.
01 mfe-state.
   05 x usage float-long occurs 4.

*> One shared executable D reconstruction kernel.
01 d-interface.
   05 d-input usage float-long occurs 4.
   05 d-delta usage float-long occurs 4.
   05 d-output usage float-long occurs 4.

*> SID source-equation reconstruction.
01 sid-state.
   05 sid-next usage float-long occurs 4.

*> PED and four-channel dynamic slice.
01 ped-power usage float-long.
01 ped-eval usage float-long.
01 ped-slice.
   05 velocity usage float-long occurs 4.

*> Reciprocal transfer parameters.
*> Values are experimental, not canonical constants.
01 step-size usage float-long value 0.05.
01 pair-gain usage float-long value 0.5.
01 counter-gain usage float-long value 0.4.

*> Pair averages and inverse inter-pair transfer.
01 active-mean usage float-long.
01 counter-mean usage float-long.
01 pair-transfer usage float-long.

01 tolerance usage float-long value 0.000001.
01 cycle-tolerance usage float-long value 0.000001.
01 state-bound usage float-long value 1000.
01 total-bound usage float-long value 1000.

*> B, C, T diagnostics.
01 b-value usage float-long.
01 c-value usage float-long.
01 t-value usage float-long.
01 b-direct usage float-long.
01 c-direct usage float-long.
01 t-direct usage float-long.

*> Additional bipolar balance diagnostics.
01 pair-balance usage float-long.
01 counter-balance usage float-long.
01 bipolar-balance usage float-long.
01 initial-total usage float-long.
01 total-drift usage float-long.
01 max-total-drift usage float-long value 0.

01 state-residual usage float-long.
01 max-residual usage float-long value 0.
01 b-residual usage float-long.
01 c-residual usage float-long.
01 t-residual usage float-long.

01 b-min usage float-long.
01 b-max usage float-long.
01 c-min usage float-long.
01 c-max usage float-long.
01 t-min usage float-long.
01 t-max usage float-long.

*> Initial state plus 100 admitted states.
01 state-history.
   05 history-row occurs 101.
      10 history-x usage float-long occurs 4.

01 history-count binary-long value 0.
01 history-index binary-long.
01 earlier-step binary-long.
01 n binary-long.
01 j binary-long.
01 k binary-long.

01 step-count binary-long value 100.
01 admitted binary-long value 0.
01 rejected binary-long value 0.
01 q-pass binary-long.
01 report-step binary-long.

*> Full four-channel cycle-return tracking.
01 cycle-distance usage float-long.
01 component-distance usage float-long.
01 best-distance usage float-long value 1.0E+30.
01 best-length binary-long value 0.
01 candidate-length binary-long.
01 cycle-count binary-long value 0.
01 first-cycle-step binary-long value 0.
01 first-cycle-length binary-long value 0.
01 min-cycle-length binary-long value 2.

*> PED modulation parameters and generated gains.
01 power-weight usage float-long value 0.2.
01 eval-weight usage float-long value 0.1.
01 ped-gain usage float-long.
01 effective-pair-gain usage float-long.
01 effective-counter-gain usage float-long.

procedure division.
main.
    move 0.2 to x(1)
    move 0.3 to x(2)
    move 0.1 to x(3)
    move 0.1 to x(4)

    compute initial-total =
        x(1) + x(2) + x(3) + x(4)

    compute b-min = x(1) - x(2)
    move b-min to b-max
    compute c-min = x(3) + x(4)
    move c-min to c-max
    move initial-total to t-min t-max

    move 1 to history-count
    perform varying j from 1 by 1 until j > 4
        move x(j) to history-x(1, j)
    end-perform

    display "RDGMFEQ BIPOLAR RECIPROCAL TEST"
    display "MF <-> COUNTER-MF INVERSE COUPLING"
    display "B = M - F"
    display "C = CM + CF"
    display "T = M + F + CM + CF"
    display "INITIAL T " initial-total
    display "CYCLE TOLERANCE " cycle-tolerance

    perform varying n from 1 by 1
        until n > step-count

        perform load-state
        perform evaluate-ped
        perform construct-coupling
        perform sid-construction
        perform ped-construction
        perform d-kernel
        perform invariant-check
        perform q-check

        if q-pass = 0
            add 1 to rejected
            display "Q REJECTED STEP " n
            exit perform
        end-if

        perform varying j from 1 by 1 until j > 4
            move d-output(j) to x(j)
        end-perform

        add 1 to admitted
        perform update-ranges
        perform detect-cycle

        add 1 to history-count
        perform varying j from 1 by 1 until j > 4
            move x(j) to history-x(history-count, j)
        end-perform

        compute report-step = function mod(n, 10)
        if n = 1 or report-step = 0
            perform show-state
        end-if
    end-perform

    display " "
    display "FINAL SUMMARY"
    display "ADMITTED " admitted
    display "REJECTED " rejected
    display "MAX RESIDUAL " max-residual
    display "MAX TOTAL DRIFT " max-total-drift
    display "B MIN " b-min
    display "B MAX " b-max
    display "C MIN " c-min
    display "C MAX " c-max
    display "T MIN " t-min
    display "T MAX " t-max

    display " "
    display "CYCLE RETURN SUMMARY"
    display "RETURN MATCHES " cycle-count
    display "BEST DISTANCE " best-distance
    display "BEST LENGTH " best-length

    if cycle-count > 0
        display "FIRST RETURN STEP "
            first-cycle-step
        display "FIRST RETURN LENGTH "
            first-cycle-length
    else
        display "NO RETURN WITHIN TOLERANCE"
    end-if

    goback.

load-state.
    perform varying j from 1 by 1 until j > 4
        move x(j) to d-input(j)
    end-perform.

construct-coupling.
    compute active-mean =
        (x(1) + x(2)) / 2

    compute counter-mean =
        (x(3) + x(4)) / 2

    *> PED-modulated inverse bipolar transfer.
    compute pair-transfer =
        effective-counter-gain *
        (active-mean - counter-mean).

sid-construction.
    *> Equation-first structural reconstruction.
    *> All four channels share PED-modulated gains.

    compute sid-next(1) =
        x(1) + step-size *
        (effective-pair-gain * (x(2) - x(1))
        - pair-transfer)

    compute sid-next(2) =
        x(2) + step-size *
        (effective-pair-gain * (x(1) - x(2))
        - pair-transfer)

    compute sid-next(3) =
        x(3) + step-size *
        (effective-pair-gain * (x(4) - x(3))
        + pair-transfer)

    compute sid-next(4) =
        x(4) + step-size *
        (effective-pair-gain * (x(3) - x(4))
        + pair-transfer).

ped-construction.
    *> PED generates the four-channel dynamic slice.
    *> Power and Evaluation now affect the update.

    compute velocity(1) =
        effective-pair-gain * (x(2) - x(1))
        - pair-transfer

    compute velocity(2) =
        effective-pair-gain * (x(1) - x(2))
        - pair-transfer

    compute velocity(3) =
        effective-pair-gain * (x(4) - x(3))
        + pair-transfer

    compute velocity(4) =
        effective-pair-gain * (x(3) - x(4))
        + pair-transfer

    perform varying j from 1 by 1 until j > 4
        compute d-delta(j) =
            step-size * velocity(j)
    end-perform.

d-kernel.
    perform varying j from 1 by 1 until j > 4
        compute d-output(j) =
            d-input(j) + d-delta(j)
    end-perform.

invariant-check.
    compute b-value =
        d-output(1) - d-output(2)
    compute c-value =
        d-output(3) + d-output(4)
    compute t-value =
        d-output(1) + d-output(2) +
        d-output(3) + d-output(4)

    compute b-direct =
        sid-next(1) - sid-next(2)
    compute c-direct =
        sid-next(3) + sid-next(4)
    compute t-direct =
        sid-next(1) + sid-next(2) +
        sid-next(3) + sid-next(4)

    compute b-residual =
        function abs(b-value - b-direct)
    compute c-residual =
        function abs(c-value - c-direct)
    compute t-residual =
        function abs(t-value - t-direct)

    *> Internal and cross-pair balance.
    compute pair-balance =
        d-output(1) - d-output(2)

    compute counter-balance =
        d-output(3) - d-output(4)

    compute bipolar-balance =
        (d-output(1) + d-output(2)) -
        (d-output(3) + d-output(4))

    compute total-drift =
        function abs(t-value - initial-total)

    if total-drift > max-total-drift
        move total-drift to max-total-drift
    end-if.

q-check.
    move 1 to q-pass
    move 0 to state-residual

    perform varying j from 1 by 1 until j > 4
        compute state-residual =
            function max(
                state-residual,
                function abs(
                    sid-next(j) - d-output(j)
                )
            )

        if function abs(d-output(j)) > state-bound
            move 0 to q-pass
        end-if
    end-perform

    if function abs(t-value) > total-bound
        move 0 to q-pass
    end-if

    compute state-residual =
        function max(
            state-residual,
            b-residual,
            c-residual,
            t-residual,
            total-drift
        )

    if state-residual > tolerance
        move 0 to q-pass
    end-if

    if state-residual > max-residual
        move state-residual to max-residual
    end-if.

update-ranges.
    compute b-min = function min(b-min, b-value)
    compute b-max = function max(b-max, b-value)
    compute c-min = function min(c-min, c-value)
    compute c-max = function max(c-max, c-value)
    compute t-min = function min(t-min, t-value)
    compute t-max = function max(t-max, t-value).

detect-cycle.
    perform varying history-index from 1 by 1
        until history-index > history-count

        compute candidate-length =
            n - (history-index - 1)

        if candidate-length >= min-cycle-length
            move 0 to cycle-distance

            perform varying k from 1 by 1 until k > 4
                compute component-distance =
                    function abs(
                        x(k) -
                        history-x(history-index, k)
                    )

                compute cycle-distance =
                    function max(
                        cycle-distance,
                        component-distance
                    )
            end-perform

            if cycle-distance < best-distance
                move cycle-distance to best-distance
                move candidate-length to best-length
            end-if

            if cycle-distance <= cycle-tolerance
                add 1 to cycle-count

                if first-cycle-step = 0
                    move n to first-cycle-step
                    move candidate-length
                        to first-cycle-length
                end-if

                compute earlier-step = history-index - 1
                display "CYCLE RETURN AT STEP " n
                display "  EARLIER STEP " earlier-step
                display "  LENGTH " candidate-length
                display "  DISTANCE " cycle-distance
            end-if
        end-if
    end-perform.

evaluate-ped.
    *> Canonical active power and selected potential.
    compute ped-power =
        (x(1) * x(1) + x(2) * x(2)) / 2

    compute ped-eval =
        function cos(x(2)) +
        function sin(x(3)) * function sin(x(3))

    *> Bounded positive PED modulation.
    compute ped-gain =
        1 +
        power-weight *
        (ped-power / (1 + ped-power)) +
        eval-weight *
        (ped-eval / (1 + function abs(ped-eval)))

    compute effective-pair-gain =
        pair-gain * ped-gain

    compute effective-counter-gain =
        counter-gain * ped-gain.

show-state.
    display "STEP " n
    display " M  " x(1)
    display " F  " x(2)
    display " CM " x(3)
    display " CF " x(4)
    display " P  " ped-power
    display " V  " ped-eval
    display " B  " b-value
    display " C  " c-value
    display " T  " t-value
    display " MF BALANCE " pair-balance
    display " COUNTER BALANCE " counter-balance
    display " BIPOLAR BALANCE " bipolar-balance
    display " TOTAL DRIFT " total-drift
    display " PED GAIN " ped-gain
    display " PAIR GAIN " effective-pair-gain
    display " COUNTER GAIN " effective-counter-gain
    display " BIPOLAR TRANSFER " pair-transfer
    display " R  " state-residual
    display " Q: ADMITTED".
