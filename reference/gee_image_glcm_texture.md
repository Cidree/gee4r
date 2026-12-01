# Computes texture metrics from the Gray Level Co-occurrence Matrix around each pixel of every band

Computes texture metrics from the Gray Level Co-occurrence Matrix around
each pixel of every band. The GLCM is a tabulation of how often
different combinations of pixel brightness values (grey levels) occur in
an image. It counts the number of times a pixel of value X lies next to
a pixel of value Y, in a particular direction and distance, and then
derives statistics from this tabulation. \<p\>This implementation
computes the 14 GLCM metrics proposed by Haralick, and 4 additional
metrics from Conners. Inputs are required to be integer valued. \<p\>The
output consists of 18 bands per input band if directional averaging is
on and 18 bands per directional pair in the kernel, if not: \<ul\>
\<li\>\<b\>ASM:\</b\> f1, Angular Second Moment; measures the number of
repeated pairs\</li\> \<li\>\<b\>CONTRAST:\</b\> f2, Contrast; measures
the local contrast of an image\</li\> \<li\>\<b\>CORR:\</b\> f3,
Correlation; measures the correlation between pairs of pixels\</li\>
\<li\>\<b\>VAR:\</b\> f4, Variance; measures how spread out the
distribution of gray-levels is\</li\> \<li\>\<b\>IDM:\</b\> f5, Inverse
Difference Moment; measures the homogeneity\</li\>
\<li\>\<b\>SAVG:\</b\> f6, Sum Average\</li\> \<li\>\<b\>SVAR:\</b\> f7,
Sum Variance\</li\> \<li\>\<b\>SENT:\</b\> f8, Sum Entropy\</li\>
\<li\>\<b\>ENT:\</b\> f9, Entropy. Measures the randomness of a
gray-level distribution\</li\> \<li\>\<b\>DVAR:\</b\> f10, Difference
variance\</li\> \<li\>\<b\>DENT:\</b\> f11, Difference entropy\</li\>
\<li\>\<b\>IMCORR1:\</b\> f12, Information Measure of Corr. 1\</li\>
\<li\>\<b\>IMCORR2:\</b\> f13, Information Measure of Corr. 2\</li\>
\<li\>\<b\>MAXCORR:\</b\> f14, Max Corr. Coefficient. (not
computed)\</li\> \<li\>\<b\>DISS:\</b\> Dissimilarity\</li\>
\<li\>\<b\>INERTIA:\</b\> Inertia\</li\> \<li\>\<b\>SHADE:\</b\> Cluster
Shade\</li\> \<li\>\<b\>PROM:\</b\> Cluster prominence\</li\> \</ul\>
More information can be found in the two papers: Haralick et. al,
'Textural Features for Image Classification',
https://doi.org/10.1109/TSMC.1973.4309314 and Conners, et al,
'Segmentation of a high-resolution urban scene using texture operators',
https://doi.org/10.1016/0734-189X(84)90197-X.

## Usage

``` r
gee_image_glcm_texture(image, size = NULL, kernel = NULL, average = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image for which to compute texture
  metrics.

- size:

  (`Integer`) The size of the neighborhood to include in each GLCM. For
  example, the size of 1 corresponds to a 3x3 square, the size of 2
  corresponds to a 5x5 square, the size of 3 corresponds to a 7x7
  square, etc. Optional. Server default: `1`.

- kernel:

  (`Kernel`) A kernel specifying the x and y offsets over which to
  compute the GLCMs. A GLCM is computed for each pixel in the kernel
  that is non-zero, except the center pixel and as long as a GLCM hasn't
  already been computed for the same direction and distance. For
  example, if either or both of the east and west pixels are set, only 1
  (horizontal) GLCM is computed. Kernels are scanned from left to right
  and top to bottom. The default is a 3x3 square, resulting in 4 GLCMs
  with the offsets (-1, -1), (0, -1), (1, -1) and (-1, 0). Optional.

- average:

  (`Boolean`) If true, the directional bands for each metric are
  averaged. Optional. Server default: `true`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.glcmTexture`.
