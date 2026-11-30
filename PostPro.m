clc
clear
Bas=load('/home/uliege/Desktop/Felipe/batch1/Baseline_data3d.mat'); Bas=Bas.data_3d;
Hyp=load('/home/uliege/Desktop/Felipe/batch1/hypnosis_data3d.mat'); Hyp=Hyp.data_3d;
%% Compute pearsion correlation based ROI to ROI connectivity (Subject x ROI x ROI)
for i=1:size(Bas)    
    Bas_corr(i,:,:)=corr(squeeze(Bas(i,:,:))');
    Hyp_corr(i,:,:)=corr(squeeze(Hyp(i,:,:))');
end

%% Mean connectivity matrix for every group (ROI x ROI)
    Bas_corr_mean=squeeze(mean(Bas_corr,1));
    Hyp_corr_mean=squeeze(mean(Hyp_corr,1));
 %% Whole Brain Mean Connectivity  
    Bas_corr_mean_wb=mean(squeeze(mean(Bas_corr,3)),2);
    Hyp_corr_mean_wb=mean(squeeze(mean(Hyp_corr,3)),2);
 %% Statestics Between Two Group Connectivity matrix   
    [h_fc,pc_fc,~,s_fc]=ttest(Bas_corr, Hyp_corr, 0.001);
    h_fc=squeeze(h_fc); pc_fc=squeeze(pc_fc); 
    p_fc=pc_fc.* h_fc; t_fc=squeeze(s_fc.tstat).* h_fc;
    figure(); imagesc(t_fc)
    %%
    figure(); 
    subplot(1,3,1); imagesc(Bas_corr_mean); colorbar; caxis([-0.25 0.25])
    title('Baseline Functional Conectivity'); xlabel('Brain Region'); ylabel('Brain Region')
    set(gca,'FontWeight','bold','FontName', 'Arial','fontsize',18)
    subplot(1,3,2); imagesc(Hyp_corr_mean); colorbar; caxis([-0.25 0.25])
    title('Hypnosis Functional Conectivity'); xlabel('Brain Region'); ylabel('Brain Region')
    set(gca,'FontWeight','bold','FontName', 'Arial','fontsize',18)
    subplot(1,3,3); imagesc(t_fc); colorbar; caxis([-4 4])
    title('Hypnosis>Baseline FC'); xlabel('Brain Region'); ylabel('Brain Region')
    set(gca,'FontWeight','bold','FontName', 'Arial','fontsize',18) 
    
    figure(); plot(Bas_corr_mean_wb, 'b-o', 'LineWidth',3,'MarkerSize',12); hold on; plot(Hyp_corr_mean_wb, 'r--*', 'LineWidth',3,'MarkerSize',12)
    title('Whole Brain Functional Connectivity (FC)'); xlabel('Mean FC value'); ylabel('No of Subjects')
    set(gca,'FontWeight','bold','FontName', 'Arial','fontsize',18)
    legend('Baseline','Hypnosis')
    
    [h_wb,p_wb,~,stats_wb]=ttest(Bas_corr_mean_wb,Hyp_corr_mean_wb, 0.05, 'left')