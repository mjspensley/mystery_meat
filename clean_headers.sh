#!/bin/zsh

# use sed edit in place to replace sequence headers with Genus and species only
## for headers that contain [organism=...]
### matched pattern:
    ### match ">" followed by anything followed by "organism=", then define capture group
    ### capture group: anything that is not "]", in other words anything from the "=" up to the "]" (i.e. organism Genus and species)
    ### match "]" followed by anything (until the end of the line)
### replace with:
    ### ">" followed by capture group (organism Genus and species)
sed -i '' 's/>.*\[organism=\([^]]*\)\].*/>\1/' translated.fa

## for headers with "Genus species mitochondrion, complete genome" format
### matched pattern:
    ### match ">" followed by anything followed by a space, then define first capture group
    ### first capture group: one capital letter followed by any number of lower case letters (Genus)
    ### match a space, then define second capture group
    ### second capture group: any number of lower case letters (species)
    ### match a space followed by mitochondrion followed by anything (until the end of the line)
### replace with:
    ### ">" followed by first then second capture group, separated by "_"
sed -i '' 's/>.*[[:space:]]\([A-Z][a-z]*\)[[:space:]]\([a-z]*\)[[:space:]]mitochondrion.*/>\1_\2/' translated.fa

## for headers with "Genus species mitochondrion, complete genome" format
### matched pattern:
    ### match ">" followed by anything followed by a space, then define first capture group
    ### first capture group: one capital letter followed by any number of lower case letters (Genus)
    ### match a space, then define second capture group
    ### second capture group: any number of lower case letters (species)
    ### match a space followed by mitochondrion followed by anything (until the end of the line)
### replace with:
    ### ">" followed by first then second capture group, separated by "_"
sed -i '' 's/>.*[[:space:]]\([A-Z][a-z]*\)[[:space:]]\([a-z]*\)[[:space:]]complete.*/>\1_\2/' translated.fa

# replace spaces with underscores in headers
sed -i '' 's/ /_/g' translated.fa