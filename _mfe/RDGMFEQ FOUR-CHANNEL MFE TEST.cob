>>SOURCE FORMAT FREE
identification division.
program-id. RDGMFEQ.

environment division.
configuration section.
repository.
    function all intrinsic.

data division.
working-storage section.

01 mfe-state.
   05 x usage float-long occurs 4.

01 d-interface.
   05 d-input usage float-long occurs 4.
   05 d-delta usage float-long occurs 4.
   05 d-output usage float-long occurs 4.

01 sid-reconstruction.
   05 sid-next usage float-long occurs 4.

01 ped-data.
   05 ped-power usage float-long.
   05 ped-eval usage float-long.
   05 counter-m-target usage float-long.
   05 counter-f-target usage float-long.

01 theta-m usage float-long value 0.5.
01 theta-f usage float-long value 0.5.
01 tolerance usage float-long value 0.000001.
01 state-bound usage float-long value 1000.

01 residual usage float-long.
01 max-residual usage float-long value 0.
01 total-state usage float-long.

01 n binary-long.
01 j binary-long.
01 admitted binary-long value 0.
01 rejected binary-long value 0.
01 q-pass binary-long.

procedure division.
main.
    move 0.2 to x(1)
    move 0.3 to x(2)
    move 0.1 to x(3)
    move 0.1 to x(4)

    display "RDGMFEQ FOUR-CHANNEL MFE TEST"
    display "M F COUNTER-M COUNTER-F"

    perform varying n from 1 by 1 until n > 10
        perform load-state
        perform sid-construction
        perform ped-construction
        perform d-kernel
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

        compute total-state =
            x(1) + x(2) + x(3) + x(4)

        display "STEP " n
        display " M  " x(1)
        display " F  " x(2)
        display " CM " x(3)
        display " CF " x(4)
        display " P  " ped-power
        display " V  " ped-eval
        display " T  " total-state
        display " R  " residual
        display " Q: ADMITTED"
    end-perform

    display "ADMITTED " admitted
    display "REJECTED " rejected
    display "MAX RESIDUAL " max-residual
    goback.

load-state.
    perform varying j from 1 by 1 until j > 4
        move x(j) to d-input(j)
    end-perform.

sid-construction.
    *> Direct source-equation reconstruction
    compute sid-next(1) =
        x(1) + 1 - x(3)

    compute sid-next(2) =
        x(2) - 1 + x(4) + function sin(x(2))

    compute sid-next(3) =
        function max(0, x(1) - theta-m)

    compute sid-next(4) =
        function max(0, theta-f - x(2)).

ped-construction.
    compute ped-power =
        (x(1) * x(1) + x(2) * x(2)) / 2

    compute ped-eval =
        function cos(x(2)) +
        function sin(x(3)) * function sin(x(3))

    *> Active M and F increments
    compute d-delta(1) = 1 - x(3)

    compute d-delta(2) =
        -1 + x(4) + function sin(x(2))

    *> Active counter-MF generators
    compute counter-m-target =
        function max(0, x(1) - theta-m)

    compute counter-f-target =
        function max(0, theta-f - x(2))

    compute d-delta(3) =
        counter-m-target - x(3)

    compute d-delta(4) =
        counter-f-target - x(4).

d-kernel.
    *> One shared D reconstruction kernel
    perform varying j from 1 by 1 until j > 4
        compute d-output(j) =
            d-input(j) + d-delta(j)
    end-perform.

q-check.
    move 1 to q-pass
    move 0 to residual

    perform varying j from 1 by 1 until j > 4
        compute residual =
            function max(
                residual,
                function abs(
                    sid-next(j) - d-output(j)
                )
            )

        if function abs(d-output(j)) > state-bound
            move 0 to q-pass
        end-if
    end-perform

    if residual > tolerance
        move 0 to q-pass
    end-if

    if residual > max-residual
        move residual to max-residual
    end-if.
