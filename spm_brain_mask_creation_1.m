%-----------------------------------------------------------------------
% Job saved on 06-Oct-2021 16:44:45 by cfg_util (rev $Rev: 6460 $)
% spm SPM - SPM12 (6470)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
clc
clear
path='/home/uliege/Desktop/Felipe/batch1/baseline/';
cd(path);
sublist=dir('Subj*'); 
%%
for i = 1:length(sublist)
    subname=sublist(i).name;

matlabbatch{i}.spm.util.imcalc.input = {
                                        ['/home/uliege/Desktop/Felipe/batch1/baseline/' subname '/T1/c1' subname '_T1_r.nii,1']
                                        ['/home/uliege/Desktop/Felipe/batch1/baseline/' subname '/T1/c2' subname '_T1_r.nii,1']
                                        ['/home/uliege/Desktop/Felipe/batch1/baseline/' subname '/T1/c3' subname '_T1_r.nii,1']
                                        ['/home/uliege/Desktop/Felipe/batch1/baseline/' subname '/T1/m' subname '_T1_r.nii,1']
                                        };
matlabbatch{i}.spm.util.imcalc.output = 'T1_r_spm_brain_mask';
matlabbatch{i}.spm.util.imcalc.outdir =  {['/home/uliege/Desktop/Felipe/batch1/baseline/' subname '/T1/']};
matlabbatch{i}.spm.util.imcalc.expression = '(i4.*(i1+i2+i3)) > 0.2';
matlabbatch{i}.spm.util.imcalc.var = struct('name', {}, 'value', {});
matlabbatch{i}.spm.util.imcalc.options.dmtx = 0;
matlabbatch{i}.spm.util.imcalc.options.mask = 0;
matlabbatch{i}.spm.util.imcalc.options.interp = 1;
matlabbatch{i}.spm.util.imcalc.options.dtype = 4;

end


