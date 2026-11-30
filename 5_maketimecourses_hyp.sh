DIR='/home/uliege/Desktop/Felipe/batch1/hypnosis'

for folder in ${DIR}/*
    do
    echo $folder
    name=`basename $folder`
    fbname=$(basename "$folder" | cut -d. -f1)

perl maketimecourses_rev_shen214.pl $DIR/$name/hypnosis/$name'_hyp.ica'/filtered_func_data_clean.nii.gz $DIR/$name/hypnosis/$name'_hyp.ica'/tc_$name $DIR/$name/hypnosis/$name'_hyp.ica'/shen_regions

done;
