DIR='/home/uliege/Desktop/Felipe/batch1/hypnosis'

ATLAS='/home/uliege/Desktop/Felipe/batch1/shen214_1mm.nii.gz'
#GROUP='S2'

for folder in ${DIR}/*
    do
    echo $folder
    name=`basename $folder`


GROUP=$name'/rest'

#cd $DIR/$name'/rest/'$name'_rest.ica'

#flirt -in $ATLAS -applyxfm -init reg/standard2example_func.mat -out shen_$name -paddingsize 0.0 -interp nearestneighbour -ref example_func.nii.gz

flirt -in $ATLAS -applyxfm -init $DIR/$name/hypnosis/$name'_hyp.ica'/reg/standard2example_func.mat -out $DIR/$name/hypnosis/$name'_hyp.ica'/shen_$name -paddingsize 0.0 -interp nearestneighbour -ref $DIR/$name/hypnosis/$name'_hyp.ica'/example_func.nii.gz

#cd ..

done;





