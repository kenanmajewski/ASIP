% Use signal X from the previous example
fs = 1000;            % Sampling frequency
T = 1/fs;             % Sampling period
L = 1500;             % Length of signal
t = (0:L-1)*T;        % Time vector

% Create a signal with two frequency components: 50 Hz and 120 Hz
S = 0.7*sin(2*pi*50*t) + sin(2*pi*120*t);
X = S + 1.5*randn(size(t));

% First, get the spectral data from periodogram without plotting
[p, f] = periodogram(X, hamming(length(X)), 2^12, fs);

% Find the 2 most prominent peaks
[pks, locs] = findpeaks(p, f, 'NPeaks', 2, 'SortStr', 'descend');

% Display the results
disp('Found Peaks:');
for i = 1:length(pks)
    fprintf(' Frequency: %.2f Hz, Power: %.2f dB\n', locs(i), 10*log10(pks(i)));
end
% Note: The periodogram output 'p' is power. If you need to convert back
% to linear amplitude for comparison with the original signal, 
% you would use sqrt(p).