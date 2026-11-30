Step 1: Follow FSL manual (MELODIC-FSL steps) to Preprocess and clean the fMRI data using FSL gui

Step 2: After cleaning the fMRI .nii data (ie.e.,  running the flirt command) extract the timeseries by following steps:

1. flirt -in $ATLAS -applyxfm -init $DIR/$name/reg/standard2example_func.mat -out
$DIR/$name/shen_$name -paddingsize 0.0 -interp nearestneighbour -ref
$DIR/$name/reg/example_func.nii.gz
You should have shen_$name.nii.gz files for all controls and patients.

2. Now you need to create 214 binary masks for 214 brain regions of the above created
.nii.gz file. For this you need to run make4D.sh script. Change the DIR to where you have
created shen_$name.nii.gz. This inherently runs make4Dmasks_shen214.pl pearl script.
Running this will create shen_regions folder inside the base folder of each subject’s
directory.

4. Next, you need to create time series from these 214 brain regions. For this, run
maketimecourses.sh script. Running this requires you to change the DIR_filt_data to
where you have filtered_func_data.nii.gz file. This will inherently run
maketimecourses_rev_shen214.pl pearl script.
After execution, you should have tc_$name folder in your base folder of each subject’s
directory.

6. Open tc_$name folder , you will see text files for each region. Next step is to
concatenate these time series for each subject and get data in dimension : N_subjects x
214 x 180
For this run final_data3d.m
