DIR='/home/uliege/Desktop/Felipe/batch1/hypnosis'

for folder in ${DIR}/*
    do
    echo $folder
    name=`basename $folder`

GROUP=$name'/hypnosis'

cd $DIR/$GROUP
fslmerge -t $name *.hdr
fslmerge -tr $name'_TR0728' $name 0.728
fslreorient2std $name'_TR0728' $name'_hyp.nii.gz'

cd ..

done;


