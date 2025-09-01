module weighted_vote_gate(
    input w,x,y,z,
    output resolution
);


    wire wx,wy,wyz;

    and gate_wx(wx,w,x);
    and gate_wy(wy,w,y);
    and gate_wyz(wyz,w,y,z);


    or gate_resolution(resolution,wx,wy,wyz);
    


endmodule