automaton("Responded Existence",s_0,b,s_1).
automaton("Responded Existence",s_1,a,s_1).
automaton("Responded Existence",s_2,a,s_2).
automaton("Responded Existence",s_2,c,s_2).
automaton("Responded Existence",s_0,c,s_0).
automaton("Responded Existence",s_0,a,s_2).
automaton("Responded Existence",s_2,b,s_1).
automaton("Responded Existence",s_1,b,s_1).
automaton("Responded Existence",s_1,c,s_1).
initial("Responded Existence",s_0).
accepting("Responded Existence",s_0).
accepting("Responded Existence",s_1).

automaton("Alternate Response",s_1,a,s_2).
automaton("Alternate Response",s_0,a,s_1).
automaton("Alternate Response",s_1,b,s_0).
automaton("Alternate Response",s_2,b,s_2).
automaton("Alternate Response",s_0,b,s_0).
automaton("Alternate Response",s_2,a,s_2).
automaton("Alternate Response",s_2,c,s_2).
automaton("Alternate Response",s_0,c,s_0).
automaton("Alternate Response",s_1,c,s_1).
initial("Alternate Response",s_0).
accepting("Alternate Response",s_0).

automaton("Precedence",s_0,b,s_1).
automaton("Precedence",s_2,b,s_2).
automaton("Precedence",s_1,a,s_1).
automaton("Precedence",s_2,a,s_2).
automaton("Precedence",s_2,c,s_2).
automaton("Precedence",s_0,c,s_0).
automaton("Precedence",s_0,a,s_2).
automaton("Precedence",s_1,b,s_1).
automaton("Precedence",s_1,c,s_1).
initial("Precedence",s_0).
accepting("Precedence",s_0).
accepting("Precedence",s_2).

automaton("Response",s_0,a,s_1).
automaton("Response",s_1,b,s_0).
automaton("Response",s_0,b,s_0).
automaton("Response",s_1,a,s_1).
automaton("Response",s_0,c,s_0).
automaton("Response",s_1,c,s_1).
initial("Response",s_0).
accepting("Response",s_0).


automaton("Exclusive Choice",s_0,a,s_2).
automaton("Exclusive Choice",s_0,b,s_3).
automaton("Exclusive Choice",s_0,c,s_0).
automaton("Exclusive Choice",s_1,a,s_1).
automaton("Exclusive Choice",s_1,b,s_1).
automaton("Exclusive Choice",s_1,c,s_1).
automaton("Exclusive Choice",s_2,a,s_2).
automaton("Exclusive Choice",s_2,b,s_1).
automaton("Exclusive Choice",s_2,c,s_2).
automaton("Exclusive Choice",s_3,a,s_1).
automaton("Exclusive Choice",s_3,b,s_3).
automaton("Exclusive Choice",s_3,c,s_3).
initial("Exclusive Choice",s_0).
accepting("Exclusive Choice",s_2).
accepting("Exclusive Choice",s_3).
































