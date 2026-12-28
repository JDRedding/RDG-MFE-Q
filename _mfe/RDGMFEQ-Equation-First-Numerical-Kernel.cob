>>SOURCE FORMAT FREE
*> SOURCE EQUATION: Milestone 1: Working numerical baseline
identification division.
program-id. RDGMFEQ.

environment division.
configuration section.
repository.
    function all intrinsic.

data division.
working-storage section.

*> SOURCE EQUATION: 
*> E(next) = E + h * g(E) * A * E
*> E = (M, F, CM, CF)
*> MF and counter-MF are internally reciprocal.
*> The two complete pairs are inversely coupled.
*> Coefficients are experimental test parameters.

01 source-parameters.
   05 step-size usage float-long value 0.05.
   05 pair-gain usage float-long value 0.5.
   05 counter-gain usage float-long value 0.4.
   05 power-weight usage float-long value 0.2.
   05 eval-weight usage float-long value 0.1.

*> One authoritative source coupling matrix.
01 source-matrix.
   05 source-row occurs 4.
      10 source-a usage float-long occurs 4.

*> SID extracted relational coefficients.
01 sid-matrix.
   05 sid-row occurs 4.
      10 sid-a usage float-long occurs 4.

*> Four-channel MFE state.
01 mfe-state.
   05 x usage float-long occurs 4.

*> Shared executable D interface.
01 d-interface.
   05 d-input usage float-long occurs 4.
   05 d-delta usage float-long occurs 4.
   05 d-output usage float-long occurs 4.

*> Source-equation reconstruction.
01 source-reconstruction.
   05 reference-x usage float-long occurs 4.

*> PED dynamic slice.
01 ped-slice.
   05 velocity usage float-long occurs 4.

01 ped-power usage float-long.
01 ped-eval usage float-long.
01 ped-gain usage float-long.
01 effective-pair-gain usage float-long.
01 effective-counter-gain usage float-long.

01 half-counter usage float-long.
01 row-sum usage float-long.
01 column-sum usage float-long.
01 matrix-residual usage float-long value 0.

*> Pair coupling diagnostics.
01 active-mean usage float-long.
01 counter-mean usage float-long.
01 pair-transfer usage float-long.

*> Numerical Q parameters.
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

*> Observed diagnostic ranges.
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
01 i binary-long.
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

    move initial-total to t-min
    move initial-total to t-max

    *> Construct source artifact once.
    perform define-source-equation
    perform extract-sid
    perform validate-source-matrix
    perform show-source

    display "RDGMFEQ EQUATION-FIRST BIPOLAR TEST"
    display "SOURCE: E' = E + H*G(E)*A*E"
    display "MF <-> COUNTER-MF INVERSE COUPLING"
    display "SID MATRIX EXTRACTED"
    display "PED DYNAMIC SLICE ENABLED"
    display "SHARED D KERNEL ENABLED"
    display "INITIAL T " initial-total
    display "MATRIX RESIDUAL " matrix-residual
    display "CYCLE TOLERANCE " cycle-tolerance

    if matrix-residual > tolerance
        display "SOURCE MATRIX VALIDATION FAILED"
        goback
    end-if

    *> Store step zero.
    move 1 to history-count
    perform varying j from 1 by 1 until j > 4
        move x(j) to history-x(1, j)
    end-perform

    perform varying n from 1 by 1
        until n > step-count

        perform load-state
        perform evaluate-ped
        perform construct-ped-slice
        perform shared-d-kernel
        perform reconstruct-source
        perform invariant-check
        perform q-check

        if q-pass = 0
            add 1 to rejected
            display "Q REJECTED STEP " n
            exit perform
        end-if

        *> Realize only admitted states.
        perform varying j from 1 by 1 until j > 4
            move d-output(j) to x(j)
        end-perform

        add 1 to admitted

        perform update-ranges
        perform detect-cycle

        *> Store admitted state.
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
    display "MATRIX RESIDUAL " matrix-residual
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

define-source-equation.
    *> Construct A from the source parameters.
    *> J = c*((M+F)-(CM+CF))/2.
    *> Reciprocal internal and inverse pair transfer.

    compute half-counter = counter-gain / 2

    compute source-a(1, 1) =
        0 - pair-gain - half-counter
    compute source-a(1, 2) =
        pair-gain - half-counter
    compute source-a(1, 3) = half-counter
    compute source-a(1, 4) = half-counter

    compute source-a(2, 1) =
        pair-gain - half-counter
    compute source-a(2, 2) =
        0 - pair-gain - half-counter
    compute source-a(2, 3) = half-counter
    compute source-a(2, 4) = half-counter

    compute source-a(3, 1) = half-counter
    compute source-a(3, 2) = half-counter
    compute source-a(3, 3) =
        0 - pair-gain - half-counter
    compute source-a(3, 4) =
        pair-gain - half-counter

    compute source-a(4, 1) = half-counter
    compute source-a(4, 2) = half-counter
    compute source-a(4, 3) =
        pair-gain - half-counter
    compute source-a(4, 4) =
        0 - pair-gain - half-counter.

extract-sid.
    *> Structural extraction from one source artifact.
    *> SID does not independently redefine coupling.
    perform varying i from 1 by 1 until i > 4
        perform varying j from 1 by 1 until j > 4
            move source-a(i, j) to sid-a(i, j)
        end-perform
    end-perform.

validate-source-matrix.
    *> Row closure and column conservation.
    *> Zero row sums: uniform state is stationary.
    *> Zero column sums: total T is conserved.
    move 0 to matrix-residual

    perform varying i from 1 by 1 until i > 4
        move 0 to row-sum
        move 0 to column-sum

        perform varying j from 1 by 1 until j > 4
            compute row-sum =
                row-sum + source-a(i, j)

            compute column-sum =
                column-sum + source-a(j, i)
        end-perform

        compute matrix-residual =
            function max(
                matrix-residual,
                function abs(row-sum),
                function abs(column-sum)
            )
    end-perform.

show-source.
    display " "
    display "SOURCE PARAMETERS"
    display "STEP SIZE " step-size
    display "PAIR GAIN " pair-gain
    display "COUNTER GAIN " counter-gain
    display "POWER WEIGHT " power-weight
    display "EVAL WEIGHT " eval-weight
    display "TOLERANCE " tolerance
    display "CYCLE TOLERANCE " cycle-tolerance
    display "STATE BOUND " state-bound
    display "TOTAL BOUND " total-bound

    display " "
    display "SOURCE MATRIX A"
    perform varying i from 1 by 1 until i > 4
        perform varying j from 1 by 1 until j > 4
            display "A(" i "," j ") = "
                source-a(i, j)
        end-perform
    end-perform

    display " "
    display "SID MATRIX"
    perform varying i from 1 by 1 until i > 4
        perform varying j from 1 by 1 until j > 4
            display "SID(" i "," j ") = "
                sid-a(i, j)
        end-perform
    end-perform.

load-state.
    perform varying j from 1 by 1 until j > 4
        move x(j) to d-input(j)
    end-perform.

evaluate-ped.
    *> PED power and selected evaluation potential.
    compute ped-power =
        (x(1) * x(1) + x(2) * x(2)) / 2

    compute ped-eval =
        function cos(x(2)) +
        function sin(x(3)) * function sin(x(3))

    *> State-dependent positive modulation.
    compute ped-gain =
        1 +
        power-weight *
        (ped-power / (1 + ped-power)) +
        eval-weight *
        (ped-eval /
        (1 + function abs(ped-eval)))

    compute effective-pair-gain =
        pair-gain * ped-gain

    compute effective-counter-gain =
        counter-gain * ped-gain

    compute active-mean =
        (x(1) + x(2)) / 2

    compute counter-mean =
        (x(3) + x(4)) / 2

    compute pair-transfer =
        effective-counter-gain *
        (active-mean - counter-mean).

construct-ped-slice.
    *> PED generates velocity from extracted SID A.
    *> No separately hard-coded four-channel equations.

    perform varying i from 1 by 1 until i > 4
        move 0 to velocity(i)

        perform varying j from 1 by 1 until j > 4
            compute velocity(i) =
                velocity(i) +
                sid-a(i, j) * x(j)
        end-perform

        compute velocity(i) =
            ped-gain * velocity(i)

        compute d-delta(i) =
            step-size * velocity(i)
    end-perform.

shared-d-kernel.
    *> Shared SID.D / PED.D numerical realization.
    perform varying i from 1 by 1 until i > 4
        compute d-output(i) =
            d-input(i) + d-delta(i)
    end-perform.

reconstruct-source.
    *> Direct source-equation reconstruction.
    *> Separate matrix data path for conformance.
    *> Not an independent symbolic proof.

    perform varying i from 1 by 1 until i > 4
        move 0 to reference-x(i)

        perform varying j from 1 by 1 until j > 4
            compute reference-x(i) =
                reference-x(i) +
                source-a(i, j) * x(j)
        end-perform

        compute reference-x(i) =
            x(i) + step-size *
            ped-gain * reference-x(i)
    end-perform.

invariant-check.
    *> B, C and T from shared D output.
    compute b-value =
        d-output(1) - d-output(2)

    compute c-value =
        d-output(3) + d-output(4)

    compute t-value =
        d-output(1) + d-output(2) +
        d-output(3) + d-output(4)

    *> Same diagnostics from source reconstruction.
    compute b-direct =
        reference-x(1) - reference-x(2)

    compute c-direct =
        reference-x(3) + reference-x(4)

    compute t-direct =
        reference-x(1) + reference-x(2) +
        reference-x(3) + reference-x(4)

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

    perform varying i from 1 by 1 until i > 4
        compute state-residual =
            function max(
                state-residual,
                function abs(
                    reference-x(i) - d-output(i)
                )
            )

        if function abs(d-output(i)) > state-bound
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
    *> Explicit comparisons avoid MIN/MAX reporting
    *> anomalies seen in earlier online runs.
    if b-value < b-min
        move b-value to b-min
    end-if
    if b-value > b-max
        move b-value to b-max
    end-if

    if c-value < c-min
        move c-value to c-min
    end-if
    if c-value > c-max
        move c-value to c-max
    end-if

    if t-value < t-min
        move t-value to t-min
    end-if
    if t-value > t-max
        move t-value to t-max
    end-if.

detect-cycle.
    *> Compare each admitted state with all earlier
    *> states separated by at least two steps.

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

show-state.
    display " "
    display "STEP " n

    display "M " x(1)
    display "F " x(2)
    display "COUNTER M " x(3)
    display "COUNTER F " x(4)

    display " "
    display "PED"
    display "POWER " ped-power
    display "EVALUATION " ped-eval
    display "PED GAIN " ped-gain
    display "EFFECTIVE PAIR GAIN "
        effective-pair-gain
    display "EFFECTIVE COUNTER GAIN "
        effective-counter-gain

    display " "
    display "COUPLING"
    display "ACTIVE MEAN " active-mean
    display "COUNTER MEAN " counter-mean
    display "BIPOLAR TRANSFER " pair-transfer

    display " "
    display "DYNAMIC SLICE"
    perform varying j from 1 by 1 until j > 4
        display "VELOCITY(" j ") " velocity(j)
    end-perform

    display " "
    display "SHARED D"
    perform varying j from 1 by 1 until j > 4
        display "D INPUT(" j ") " d-input(j)
        display "D DELTA(" j ") " d-delta(j)
        display "D OUTPUT(" j ") " d-output(j)
    end-perform

    display " "
    display "SOURCE RECONSTRUCTION"
    perform varying j from 1 by 1 until j > 4
        display "REFERENCE(" j ") " reference-x(j)
    end-perform

    display " "
    display "B C T"
    display "B " b-value
    display "C " c-value
    display "T " t-value
    display "B DIRECT " b-direct
    display "C DIRECT " c-direct
    display "T DIRECT " t-direct

    display " "
    display "BALANCE"
    display "MF BALANCE " pair-balance
    display "COUNTER BALANCE " counter-balance
    display "BIPOLAR BALANCE " bipolar-balance

    display " "
    display "Q VALIDATION"
    display "B RESIDUAL " b-residual
    display "C RESIDUAL " c-residual
    display "T RESIDUAL " t-residual
    display "STATE RESIDUAL " state-residual
    display "TOTAL DRIFT " total-drift
    display "MAX TOTAL DRIFT " max-total-drift
    display "Q PASS " q-pass
    display "ADMITTED COUNT " admitted
    display "REJECTED COUNT " rejected.
