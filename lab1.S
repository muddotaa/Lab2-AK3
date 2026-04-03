.global lab1
.syntax unified
.thumb

#define A #4
#define B #6
#define C #3

lab1:
    push {r4, lr}

    // r0 = a
    mov r0, A
    // r1 = b
    mov r1, B

    // (a + b)
    add r0, r0, r1

    // (a + b) / 2
    lsrs r0, r0, #1

    // зберегти проміжний результат
    mov r4, r0

    // r0 = c
    mov r0, C
    bl factorial

    // r0 = factorial(c), r4 = (a+b)/2
    add r0, r4, r0

    pop {r4, pc}

factorial:
    push {r1, lr}

    mov r1, #1

fact_loop:
    cmp r0, #1
    ble fact_done

    mul r1, r1, r0
    subs r0, r0, #1
    b fact_loop

fact_done:
    mov r0, r1
    pop {r1, pc}
