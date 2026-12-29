if LoadPackage("digraphs") <> true then
    Error("Required GAP package Digraphs could not be loaded");
fi;

Print("AQARION_HISTORY_ENCODING_REGRESSION\n");

# Basic coloured directed graph canonicalization.
D1 := Digraph([[2],[3],[]]);
C1 := [1,2,3];

D2 := Digraph([[],[3],[1]]);
C2 := [3,1,2];

D3 := Digraph([[2],[3],[]]);
C3 := [1,3,2];

if not IsIsomorphicDigraph(D1,D2,C1,C2) then
    Error("Relabelled graph isomorphism failed");
fi;
Print("ISO=true\n");

if BlissCanonicalDigraph(D1,C1) <> BlissCanonicalDigraph(D2,C2) then
    Error("Canonical equality failed");
fi;
Print("CANON_EQ=true\n");

if BlissCanonicalDigraph(D1,C1) = BlissCanonicalDigraph(D3,C3) then
    Error("Non-isomorphic coloured graphs were not distinguished");
fi;
Print("NONISO_CANON_NE=true\n");

# AQARION history membership encoding.
H := Digraph([
    [4,7,9],
    [5,7,9],
    [6,8,9],
    [],[],[],[],[],[]
]);
C := [1,1,1,2,2,2,3,3,4];

# A relabelled copy of the same coloured membership graph.
Hp := Digraph([
    [],[],[],[],[],[],
    [4,2,1],
    [5,3,1],
    [6,3,1]
]);
Cp := [4,3,3,2,2,2,1,1,1];

# Same colours, but one membership arc is changed.
Ha := Digraph([
    [4,7,9],
    [5,7,9],
    [6,7,9],
    [],[],[],[],[],[]
]);

if not IsIsomorphicDigraph(H,Hp,C,Cp) then
    Error("Relabelled history encoding is not isomorphic");
fi;
Print("HIST_ISO=true\n");

if BlissCanonicalDigraph(H,C) <> BlissCanonicalDigraph(Hp,Cp) then
    Error("Relabelled history canonical forms differ");
fi;
Print("HIST_CANON_EQ=true\n");

if BlissCanonicalDigraph(H,C) = BlissCanonicalDigraph(Ha,C) then
    Error("Changed membership arc was not detected");
fi;
Print("ALTERED_NE=true\n");

# Negative control: alter a stage colour.
Cbad := [1,1,1,2,2,2,3,4,4];

if BlissCanonicalDigraph(H,C) = BlissCanonicalDigraph(H,Cbad) then
    Error("Changed stage colour was not detected");
fi;
Print("STAGE_COLOUR_CHANGE_DETECTED=true\n");

Print("REGRESSION_RESULT=PASS\n");
QUIT;
