function [R,napis] = porownaj(BW1,BW2)

R=xor(BW1,BW2);
ile=size(find(R~=0),1);
if ( isempty(find(R~=0)) )
    napis='No differences in images';
else
    napis=['Differences occur in the images in ' num2str(ile) ' pixels'];
end
