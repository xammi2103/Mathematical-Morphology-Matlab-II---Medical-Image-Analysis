% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %
%                     Wydzia³ In¿ynierii Biomedycznej                     %      
%                Katedra Informatyki i Aparatury Medycznej                %
%                                                                         %
%              Laboratorium Przetwarzania Obrazów Medycznych              %
%                                 æw.  5                                  %
%                  MATEMATYCZNA MORFOLOGIA OBRAZOWA cz. 2                 %
%                                  © ww                                   %
% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %

clear; clc; clf; close all;

zadanie = input('Type exercise number: ');

% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %
%   EXCERSISE 1. Morphological gradient
% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %
if (zadanie==1)
    I = imresize(im2bw(imread('Osmiokaty.png')),.13);
% ----------------------------------------------------------------------- %
% define structural elements
    B_horizontal = [0 0 0; 1 1 1; 0 0 0];
    B_vertical = [0 1 0; 0 1 0; 0 1 0];
    B_diagonal  = [1 0 0; 0 1 0; 0 0 1];
% define dilate/erosion with suitable structural element
    D_horizontal = imdilate(I, B_horizontal);
    D_vertical = imdilate(I, B_vertical);
    D_diagonal = imdilate(I, B_diagonal);
    E_horizontal = imerode(I,  B_horizontal);
    E_vertical = imerode(I,  B_vertical);
    E_diagonal = imerode(I,  B_diagonal);
% define required edges
    HoriExt = D_horizontal - I; 
    VertInt = I - E_vertical;
    DiagEI = D_diagonal - E_diagonal;
% ----------------------------------------------------------------------- %    
    h = figure(1); set(gcf,'units','normalized','outerposition',[0 0 1 1]);
    subplot(2,3,[1 3]); imshow(I);   xlabel('Original image','FontSize',14); title('Directional image gradient','FontSize',24);
    subplot(2,3,4);     imshow(HoriExt); xlabel('Horizontal external edges','FontSize',14);
    subplot(2,3,5);     imshow(VertInt); xlabel('Vertical internal edges','FontSize',14);
    subplot(2,3,6);     imshow(DiagEI); xlabel('Diagonal and both external and internal edges','FontSize',14);
end
% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %
%   EXCERSISE 2. Conditional erosion
% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %
if (zadanie==2)
    I = imread('circles.png');
    EW = bwulterode(I);

    h = figure(1); set(gcf,'units','normalized','outerposition',[0 0 1 1]);
    subplot(1,2,1); imshow(I);  xlabel('Original image','FontSize',14); title('Conditional erosion','FontSize',24);
    subplot(1,2,2); imshow(EW); xlabel({'Conditional erosion';'bwulterode() function'},'FontSize',14);
% ----------------------------------------------------------------------- %    
% define distance using bwdist() function
    Distance = bwdist(~I);
% find pixels with maximum distance value 
    MaxDist = imregionalmax(Distance) & I;
% ----------------------------------------------------------------------- %
    [R,napis] = porownaj(EW,MaxDist);
    
    h = figure(2); set(gcf,'units','normalized','outerposition',[0 0 1 1]);
    subplot(2,3,1);       imshow(I);           xlabel('Original image','FontSize',14);
    subplot(2,3,2);       imshow(EW);          xlabel({'Conditional erosion';'bwulterode() function'},'FontSize',14); title('Conditional erosion','FontSize',24);
    subplot(2,3,4);       imshow(Distance,[]); xlabel('The distance for pixels situated inside image structures','FontSize',14);
    subplot(2,3,5);       imshow(MaxDist,[]);  xlabel('Points with maximum distance value','FontSize',14);
    subplot(2,3,[3 6]);   imshow(R,[]);        xlabel(napis,'FontSize',14);
end
% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %
%   EXCERSISE 3. Reconstruction of border structures and border cleaning
% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %
if (zadanie==3)
    I = logical(imread('image.png'));
    
% ----------------------------------------------------------------------- %    
% define the marker image for border structure reconstruction 
    marker = false(size(I));
    marker(1,:)   = I(1,:);
    marker(end,:) = I(end,:);
    marker(:,1)   = I(:,1);
    marker(:,end) = I(:,end);

% use of imreconstruct() function
    R = imreconstruct(marker,I);
    
% the image without border structures
    ObB = I & ~R;
% ----------------------------------------------------------------------- %    

    h = figure(1); set(gcf,'units','normalized','outerposition',[0 0 1 1]);
    subplot(2,2,1); imshow(I,[]); title('Original image','FontSize',14);
    subplot(2,2,2); imshow(marker,[]); title({'Marker image',' for border structures reconstruction'},'FontSize',14);
    subplot(2,2,3); imshow(R,[]); title('Border structures','FontSize',14);
    subplot(2,2,4); imshow(ObB,[]); title('Image without border structures','FontSize',14);
end
% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %
%   EXCERSISE 4. Background reconstruction
% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %
if (zadanie==4)
    I = logical(imread('image.png'));
    
% ----------------------------------------------------------------------- %    
% marker image for background reconstruction
    marker = false(size(I));
    marker(1,:)   = ~I(1,:);
    marker(end,:) = ~I(end,:);
    marker(:,1)   = ~I(:,1);
    marker(:,end) = ~I(:,end);
    
% use of imreconstruct() function
    R = imreconstruct(marker, ~I);
% ----------------------------------------------------------------------- %
    h = figure(1); set(gcf,'units','normalized','outerposition',[0 0 1 1]);
    subplot(1,3,1); imshow(I,[]); title('Original image','FontSize',14);
    subplot(1,3,2); imshow(marker,[]); title({'Marker image','for background reconstruction'},'FontSize',14);
    subplot(1,3,3); imshow(R,[]); title('Background reconstruction','FontSize',14);
end
% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %
%   EXCERSISE 5. Reconstruction and holes filling
% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %
if (zadanie==5)
    I = logical(imread('image.png'));
    
% ----------------------------------------------------------------------- %    
% marker image for holes filling
    Ic = ~I;

    marker = false(size(I));
    
    marker(1,:)   = Ic(1,:);
    marker(end,:) = Ic(end,:);
    marker(:,1)   = Ic(:,1);
    marker(:,end) = Ic(:,end);
    
% use of imreconstruct() function
    R = imreconstruct(marker, Ic);
    
% image of holes 
    O = Ic & ~R;
    
% replica of the original without holes
    IbO = I | O;
% ----------------------------------------------------------------------- %
    h = figure(1); set(gcf,'units','normalized','outerposition',[0 0 1 1]);
    subplot(2,2,1); imshow(I,[]); title('Original image','FontSize',14);
    subplot(2,2,2); imshow(marker,[]); title({'Marker image','for reconstruction'},'FontSize',14);
    subplot(2,2,3); imshow(O,[]); title('Image of holes','FontSize',14);
    subplot(2,2,4); imshow(IbO,[]); title('Replica of the original without holes','FontSize',14);
% ----------------------------------------------------------------------- %    
% Modifications for all holes detection (also unique)
% ----------------------------------------------------------------------- %    
% use of imreconstruct() function
    R = imreconstruct(marker, Ic);
    
% image of holes
    O = Ic & ~R;
    
% replica of the original without holes
    IbO = I | O;
% ----------------------------------------------------------------------- %
    h = figure(2); set(gcf,'units','normalized','outerposition',[0 0 1 1]);
    subplot(2,2,1); imshow(I,[]); title('Original image','FontSize',14);
    subplot(2,2,2); imshow(marker,[]); title({'Marker image','for reconstruction'},'FontSize',14);
    subplot(2,2,3); imshow(O,[]); title('Image of holes','FontSize',14);
    subplot(2,2,4); imshow(IbO,[]); title('Replica of the original without holes','FontSize',14);
end
% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %
%   EXCERSISE 6. Functions bwmorph() oraz bwperim()
% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %
if (zadanie==6)
    I = imread('circles.png');
    X = bwmorph(I,'remove');
    Y = bwperim(I);
    [R_XY,napis_XY] = porownaj(X,Y);
    
    h = figure(1); set(gcf,'units','normalized','outerposition',[0 0 1 1]); 
    subplot(2,3,[1 4]);	imshow(I);      xlabel('Original image','FontSize',14);
    subplot(2,3,2);     imshow(X);      xlabel('bwmorph(...,''remove'')','FontSize',14);
    subplot(2,3,5);     imshow(Y);      xlabel('bwperim(...)','FontSize',14);
    subplot(2,3,[3 6]); imshow(R_XY);   xlabel(napis_XY,'FontSize',14); title({'Comparizon of both functions:';'  * bwmorph(...,''remove'')';'  * bwperim(...)'},'FontSize',14);
% ----------------------------------------------------------------------- %    
% define suitable operation with structural element
    se = strel('square', 3);
    Z = I & ~imerode(I, se);
% ----------------------------------------------------------------------- %    
    [R_XZ,napis_XZ] = porownaj(X,Z);
    [R_YZ,napis_YZ] = porownaj(Y,Z);

    h = figure(2); set(gcf,'units','normalized','outerposition',[0 0 1 1]); 
    subplot(2,3,1);     imshow(X);      xlabel('bwmorph(...,''remove'')','FontSize',14);
    subplot(2,3,4);     imshow(Y);      xlabel('bwperim(...)','FontSize',14);
    subplot(2,3,[2 5]);	imshow(Z);      xlabel({'What kind of operation is it?';'What is stuctural element looks like?'},'FontSize',24);
    subplot(2,3,3);     imshow(R_XZ);   xlabel(napis_XZ,'FontSize',14);
    subplot(2,3,6);     imshow(R_YZ);   xlabel(napis_YZ,'FontSize',14);
end
% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %
%   EXCERSISE 7. Binary image labeling
% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % %
if (zadanie==7)
    I = im2bw(imread('rice.png'));
    L = bwlabel(I);
    NofE = max(max(L));
    podpis1 = ['The number of image structures: ', num2str(NofE)];
    Lr = zeros(size(L));
    etykieta = 1;
    mask = I;
    
    while(1)
        idx = find(mask~=0);
        if ( isempty(idx) )
            break;
        else
            jedynka = idx(1);
        end
        marker = false(size(mask));
        marker(jedynka) = 1;
        
% ----------------------------------------------------------------------- %    
% reconctruct required image structure
        struktura = imreconstruct(marker,mask);
% ----------------------------------------------------------------------- %    
        
% ----------------------------------------------------------------------- %    
% find indices of pixels included in reconstructed structure - step 4 of the algorithm
        idx = find(struktura);
% ----------------------------------------------------------------------- %    

        if ( isempty(idx) )
            break;
        end
% ----------------------------------------------------------------------- %    
% set new label for pixels with indices idx
        Lr(idx) = etykieta;
% ----------------------------------------------------------------------- %    

        mask(idx) = 0;
        
% ----------------------------------------------------------------------- %    
% set new label value for the next iteration
        etykieta = etykieta + 1;
% ----------------------------------------------------------------------- %
    end
    NofE = max(max(Lr));
    podpis2 = ['The number of image structures: ', num2str(NofE)];

    h = figure(1); set(gcf,'units','normalized','outerposition',[0 0 1 1]); 
    subplot(2,2,[1 2]); imshow(I);     xlabel('Original image','FontSize',14);    title('Binary image labeling','FontSize',24);
    subplot(2,2,3);     imshow(L,[]);  xlabel({'Labeled image - bwlabel() function';podpis1},'FontSize',14);
    subplot(2,2,4);     imshow(Lr,[]); xlabel({'Labeled image - algorithm with reconstruction';podpis2},'FontSize',14);
end