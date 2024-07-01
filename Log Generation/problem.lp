activity(a).
activity(b).
activity(c).
activity(d).
activity(e).

template(0,"Exclusive Choice").
activation(0,c).
target(0,d).

template(1,"Response").
activation(1,a).
target(1,c).

template(2,"Responded Existence").
activation(2,a).
target(2,e).

template(3,"Precedence").
activation(3,e).
target(3,a).

template(4,"Alternate Response").
activation(4,b).
target(4,c).
