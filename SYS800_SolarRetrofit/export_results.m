function export_results(resultsDir)
% Export caller workspace results without changing simulation calculations.
% Can also be called after a separate Monte Carlo run.
if nargin<1
    resultsDir=fullfile(pwd,'results',char(datetime('now','Format','yyyyMMdd_HHmmss_SSS')));
end
if ~isfolder(resultsDir), mkdir(resultsDir); end
figureDir=fullfile(resultsDir,'figures');
if ~isfolder(figureDir), mkdir(figureDir); end
vars=evalin('caller','whos');
for k=1:numel(vars)
    n=vars(k).name;
    if strcmp(vars(k).class,'table')
        try
            writetable(evalin('caller',n),fullfile(resultsDir,[n '.csv']));
        catch ME
            warning('Could not export %s: %s',n,ME.message);
        end
    end
end
names={'homeownerInputs','decisionConfig','decisionPairwise','decisionWeights','decisionCR','decisionBounds'};
fid=fopen(fullfile(resultsDir,'model_inputs_and_weights.txt'),'w');
assert(fid>=0,'Cannot open results metadata file.');
cleanup=onCleanup(@() fclose(fid));
for k=1:numel(names)
    n=names{k};
    if evalin('caller',sprintf('exist(''%s'',''var'')',n))
        v=evalin('caller',n);
        fprintf(fid,'%s:\n%s\n',n,evalc('disp(v)'));
    end
end
profiles={'Financial','Balanced','GridIndependence'};
judgments=[3 5 2;1 1 1;2 1/3 1/5];
weights=zeros(3,3); cr=zeros(3,1);
for k=1:3
    [w,cr(k),A]=decision.calculateAHPWeights(judgments(k,:));
    weights(k,:)=w(:)';
    writematrix(A,fullfile(resultsDir,['pairwise_' profiles{k} '.csv']));
end
writetable(table(string(profiles(:)),weights(:,1),weights(:,2),weights(:,3),cr, ...
    'VariableNames',{'Profile','Economics','Affordability','GridIndependence','CR'}), ...
    fullfile(resultsDir,'profile_weights.csv'));
figs=findall(groot,'Type','figure');
for k=1:numel(figs)
    try
        exportgraphics(figs(k),fullfile(figureDir,sprintf('Figure_%02d.png',figs(k).Number)),'Resolution',200);
    catch ME
        warning('Figure export failed: %s',ME.message);
    end
end
fprintf('Results exported to %s\n',resultsDir);
end
