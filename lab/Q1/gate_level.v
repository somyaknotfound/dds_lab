


module vote_circuit(

    input A,B,C,D,
    output W,T

);

    // internal wires for winner logic 
    wire abc,abd,acd,bcd;

    // internal wire for tie logic minterms with two ones

    wire not_a,not_b,not_c,not_d;
    wire m3,m5,m6,m9,m10,m12;

    // winner logic w = abc+abd+acd+bcd

    and gate_abc(abc,A,B,C);
    and gate_abd(abd,A,B,D);
    and gate_acd(acd,A,C,D);
    and gate_bcd(bcd,B,C,D);
    or gate_w(W,abc,abd,acd,bcd);


    // tie logic

    not gate_not_a(not_a,A);
    not gate_not_b(not_b,B);
    not gate_not_c(not_c,C);
    not gate_not_d(not_d,D);

    // all combn with with only 2 ones
     and gate_m3(m3, not_a, not_b, C, D);      // 0011
    and gate_m5(m5, not_a, B, not_c, D);      // 0101
    and gate_m6(m6, not_a, B, C, not_d);      // 0110
    and gate_m9(m9, A, not_b, not_c, D);      // 1001
    and gate_m10(m10, A, not_b, C, not_d);    // 1010
    and gate_m12(m12, A, B, not_c, not_d);    // 1100

    or gate_t(T,m3,m5,m6,m9,m10,m12);



endmodule

