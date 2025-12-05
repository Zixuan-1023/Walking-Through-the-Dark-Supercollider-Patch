s.boot；
(
SynthDef.new(\sin5,{
 var signal;
 var signal1;
 var signal2;
 var signal3;
 var signal4;
 var signal5;
 var freq2;
 var modsin;
 //XLine.kr(
 modsin = SinOsc.kr(0.5) * 80 + 81;//1-161
 signal1 = SinOsc.kr(modsin);//-1-1
 freq2 = (signal1 * 80) + 440;//400-480
 signal2 = SinOsc.ar(freq2) * 0.7;
 signal = signal1*signal2;
 signal2 = SinOsc.ar(445) * 0.7;
 signal3 = SinOsc.ar(450) * 0.7;
 signal4 = SinOsc.ar(455) * 0.7;
 signal5 = SinOsc.ar(460) * 0.7;
 signal = (signal) * 0.9;
 Out.ar(0,signal2);
 Out.ar(1,signal2);
}).add;
)
y = Synth.new(\sin5);

y.free;

(
SynthDef.new(\test,{
	var sin;
	sin=SinOsc.ar(440,0,1);
	Out(0,sin);
}).add;
)

z=Synth.new(\test);

z.free;