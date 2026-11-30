DIR='/home/uliege/Desktop/Felipe/batch1/hypnosis'

for folder in ${DIR}/*
    do
    echo $folder
    name=`basename $folder`
    fbname=$(basename "$folder" | cut -d. -f1)

    perl make4Dmasks_shen214.pl $DIR/$name/hypnosis/$name'_hyp.ica'/shen_$name $DIR/$name/hypnosis/$name'_hyp.ica'/shen_regions
done

