function applyScienceStyle()
% APPLYSCIENCESTYLE  Set up a publication-quality style for MATLAB figures.

  % Root (groot) default settings
  s = groot;

  % Font
  s.defaultAxesFontName             = 'Arial';
  s.defaultTextFontName             = 'Arial';
  s.defaultAxesFontSize             = 14;
  s.defaultTextFontSize             = 14;
  s.defaultAxesTitleFontWeight      = 'bold';

  % Lines and markers
  s.defaultLineLineWidth            = 1.5;
  s.defaultLineMarkerSize           = 8;

  % Colors: a cycle of 7 color-blind-friendly hues
  s.defaultAxesColorOrder = [...
    0.000, 0.447, 0.741; ... % blue
    0.850, 0.325, 0.098; ... % orange
    0.929, 0.694, 0.125; ... % yellow
    0.494, 0.184, 0.556; ... % purple
    0.466, 0.674, 0.188; ... % green
    0.301, 0.745, 0.933; ... % light blue
    0.635, 0.078, 0.184  ... % dark red
  ];

  % Axes decoration
  s.defaultAxesLineWidth            = 1;        % axis line thickness
  s.defaultAxesBox                  = 'on';     % draw box around axes
  s.defaultAxesGridAlpha            = 0.3;      % grid transparency
  s.defaultAxesGridLineStyle        = '-',    % grid line style
  s.defaultAxesXGrid                = 'on';
  s.defaultAxesYGrid                = 'on';
  s.defaultAxesTickDir              = 'out';    % ticks point out
  s.defaultAxesTickLength           = [0.015 0.025];
  s.defaultAxesMinorGridLineStyle   = ':';
  s.defaultAxesXMinorGrid           = 'on';
  s.defaultAxesYMinorGrid           = 'on';

  % Legend
  s.defaultLegendBox                = 'off';
  s.defaultLegendFontSize           = 12;

  % Figure background
  s.defaultFigureColor              = [1 1 1];

end
