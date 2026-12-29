function rls_law(block)
setup(block);

function setup(block)
block.NumInputPorts  = 3;
block.NumOutputPorts = 3;
block.SetPreCompInpPortInfoToDynamic;
block.SetPreCompOutPortInfoToDynamic;
for k = 1:3
    block.InputPort(k).Dimensions = 1;
    block.InputPort(k).DirectFeedthrough = false;
    block.OutputPort(k).Dimensions = 1;
end
block.SampleTimes = [1e-4 0];
block.SimStateCompliance = 'DefaultSimState';
block.RegBlockMethod('SetInputPortSamplingMode', @setMode);
block.RegBlockMethod('PostPropagationSetup', @makeState);
block.RegBlockMethod('InitializeConditions', @initState);
block.RegBlockMethod('Outputs', @outputs);
block.RegBlockMethod('Update', @update);

function setMode(block, idx, mode)
block.InputPort(idx).SamplingMode = mode;
for k = 1:3
    block.OutputPort(k).SamplingMode = mode;
end

function makeState(block)
block.NumDworks = 1;
block.Dwork(1).Name = 'd';
block.Dwork(1).Dimensions = 14;
block.Dwork(1).DatatypeID = 0;
block.Dwork(1).Complexity = 'Real';
block.Dwork(1).UsedAsDiscState = true;

function initState(block)
rng(1);
d = zeros(14,1);
d(3) = 1e4;  d(6) = 1e4;      % P
d(8) = 0.264;  d(9) = 100;    % starting amplitude, e_hat
block.Dwork(1).Data = d;

function outputs(block)
d = block.Dwork(1).Data;
block.OutputPort(1).Data = d(8);
block.OutputPort(2).Data = d(9);
block.OutputPort(3).Data = -d(1);

function update(block)
sig = 0.005;  lam = 1 - 1e-4/0.25;  e_tgt = 1.0;  g = 0.05;
a = exp(-2*pi*40*1e-4);                  % 40 Hz high-pass
t = block.CurrentTime;
d = block.Dwork(1).Data;
v = block.InputPort(1).Data + sig*randn;
i = block.InputPort(2).Data;
A = block.InputPort(3).Data;
if d(7) == 0, d(11) = v;  d(12) = i;  d(7) = 1; end
d(13) = a*(d(13) + v - d(11));           % filtered voltage
d(14) = a*(d(14) + i - d(12));           % filtered current
d(11) = v;  d(12) = i;
if t >= 0.15
    th = d(1:2);  P = reshape(d(3:6), 2, 2);
    phi = [d(14); 1];
    K  = P*phi/(lam + phi'*P*phi);
    th = th + K*(d(13) - phi'*th);
    P  = (P - K*phi'*P)/lam;
    d(1:2) = th;  d(3:6) = P(:);
    d(9) = 100*sig*sqrt(P(1,1)/(1 + lam))/max(abs(th(1)), 0.005);
end
if t >= 0.3 && mod(round(t/1e-4), 500) == 0
    A = A*exp(g*max(-1, min(1, log(d(9)/e_tgt))));
    d(8) = max(0.02, min(A, 1.0));
end
block.Dwork(1).Data = d;
