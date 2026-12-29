function r = rand_normal_2sd(minVal, maxVal)
% randWithin2SD  Generates a random value from a normal distribution
% constrained to fall within the user‑specified ±2SD range.
%
%   INPUTS
%     minVal : lower bound (mean − 2*SD)
%     maxVal : upper bound (mean + 2*SD)
%
%   OUTPUT
%     r : randomly drawn value within [minVal, maxVal]
%
% Example:
%    x = randWithin2SD(10, 30);

    % Compute mean and SD based on 2SD range
    mu = (maxVal + minVal)/2;
    sigma = (maxVal - minVal)/4;

    % Set truncation bounds
    a = (minVal - mu)/sigma;
    b = (maxVal - mu)/sigma;

    % Use truncated normal sampling
    r = truncnormSample(mu, sigma, a, b);

end

% ---------------------------------------------------------------------
function x = truncnormSample(mu, sigma, a, b)
% truncnormSample - draw one sample from a truncated normal
%
%   Uses inverse transform sampling for a truncated normal

    % CDF limits
    Fa = normcdf(a, 0, 1);
    Fb = normcdf(b, 0, 1);

    % Uniform in truncated range
    u = Fa + (Fb - Fa)*rand;

    % Inverse normal CDF
    z = norminv(u, 0, 1);

    % scale back to original
    x = mu + sigma*z;
end
