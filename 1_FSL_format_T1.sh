DIR='/home/uliege/Desktop/Felipe/batch1/baseline'

for folder in ${DIR}/*
    do
    echo $folder
    name=`basename $folder`

# GROUP=$name'/data/sess_1/mprage'

cd $DIR/$name/T1


fslchfiletype NIFTI_GZ *hdr $name'_T1'
fslreorient2std $name'_T1.nii.gz' $name'_T1_r.nii.gz'

cd ..

done;


