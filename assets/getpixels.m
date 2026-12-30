numbernames = {'one' 'two' 'three' 'four' 'five' 'six' 'seven' 'eight' 'nine'};
hex = [arrayfun( @num2str, 1:9, 'UniformOutput', false ) 'A' 'B' 'C' 'D' 'E' 'F'];
urlparts.ArabicIndic = arrayfun( @(x)(['066' num2str(x) '/arabicindic_digit_' numbernames{x}]), 1:9, 'UniformOutput', false );
urlparts.Arabic = arrayfun( @(x)(['003' num2str(x) '/digit_' numbernames{x}]), 1:9, 'UniformOutput', false );
urlparts.Chinese = {'4e00/cjk_ideograph_first' '4e8c/sample' '4e09/sample' '56DB/sample' '4E94/sample' '516D/sample' '4E03/sample' '516B/sample' '4E5D/sample'};
urlparts.Bengali = arrayfun( @(x)(['09e' hex{x+6} '/bengali_digit_' numbernames{x}]), 1:9, 'UniformOutput', false );
urlparts.Devanagari = arrayfun( @(x)(['096' hex{x+6} '/devanagari_digit_' numbernames{x}]), 1:9, 'UniformOutput', false );
urlparts.Tamil = arrayfun( @(x)(['0BE' hex{x+6} '/tamil_digit_' numbernames{x}]), 1:9, 'UniformOutput', false );
urlparts.Burmese = arrayfun( @(x)(['104' num2str(x) '/myanmar_digit_' numbernames{x}]), 1:9, 'UniformOutput', false );
urlparts.Dzhongkha = arrayfun( @(x)(['0F2' num2str(x) '/tibetan_digit_' numbernames{x}]), 1:9, 'UniformOutput', false );
urlparts.Khmer = arrayfun( @(x)(['17E' num2str(x) '/khmer_digit_' numbernames{x}]), 1:9, 'UniformOutput', false );
urlparts.Mongolian = arrayfun( @(x)(['181' num2str(x) '/khmer_digit_' numbernames{x}]), 1:9, 'UniformOutput', false );
urlparts.Suzhou = arrayfun( @(x)(['302' num2str(x) '/hangzhou_digit_' numbernames{x}]), 1:9, 'UniformOutput', false );
%urlparts.Javanese = arrayfun( @(x)(['A9D' num2str(x) '/javanese_digit_' numbernames{x}]), 1:9, 'UniformOutput', false );


lang = 'Suzhou';
pixels = [];
subplots = [1 2 3 7 8 9 13 14 15];
fprintf( 'c(' );
sep = [repmat( ',', [1 8] ) ')' ];
for urlparti=1:9
    urlpart = urlparts.(lang){urlparti};
    subplot(3,6,subplots(urlparti)); [im, map, alpha] = imread(['http://www.fileformat.info/info/unicode/char/' urlpart '.png']);
    im = im(1:100,:,:);
    alpha = alpha(1:100,:);
    f = imshow(im);
    set(f, 'AlphaData', alpha); title( num2str( length(find( alpha(1:100,:)==255 ) ) ) );
    pixel = length(find(alpha(1:100,:)==255));
    pixels = [pixels pixel];
    fprintf( [num2str(pixel) sep(urlparti) ' '] );
end;
fprintf('\n');
subplot(3,6,[4 5 6 10 11 12 16 17 18]);scatter(1:9,pixels)



