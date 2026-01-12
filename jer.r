a = read.csv('results_annotated.csv',as.is=F)

print("Size of full dataset")
print(nrow(a))

print("Non-matches vs matches in full dataset")
print(table(a$match_code))

#creates subset excluding various error sources
cleanset = droplevels(subset(a, is.na(tense.jer) & is.na(imperative) & is.na(orthography) & is.na(category_change) & is.na(soft.SF) & is.na(irregular_change)))

print("Size of cleaned dataset")
print(nrow(cleanset))

print("Non-matches vs matches in cleaned dataset")
print(table(cleanset$match_code))
print(prop.table(table(cleanset$match_code)))

#creates subset of all items in cleanset tagged "cluster"
cluster = droplevels(subset(cleanset,cluster=="1"))

print("Number of items tagged 'cluster'")
print(nrow(cluster))

print("Share of cluster items also tagged 'analogy'")
print(table(!is.na(cluster$analogy)))

print("Share of cluster items also tagged 'prefix.issue'")
print(table(!is.na(cluster$prefix.issue)))

analogy = droplevels(subset(cleanset,analogy==1))

print("Number of items tagged 'analogy'")
print(nrow(analogy))

print("Share of analogy items also tagged 'cluster'")
print(table(analogy$cluster=='1'))

#writes cluster subset to file
#write.csv(cluster, "cls.csv",row.names=F,quote=F)

#reads manually annotated cluster subset file
c = read.csv('cluster.csv',as.is=F)

#make pos column
c$pos = substr(c$oes_lemma,1,2)

#create subset with only resolved clusters in nominal roots
roots = droplevels(subset(c, position != 'prefix' & position != 'suffix' & position != 'verb root' & type != 'TRЪT'))

print("Resolved consonant clusters in nominal roots (TRЪT excluded)")
print(nrow(roots))

print("Number of OES lemmas involved")
print(levels(roots$oes_lemma))

print("Multiple with morpheme boundary")
print(subset(roots, multiple == "morph boundary first")$wiki_form)
print(subset(roots, multiple == "morph boundary first")$predicted)

print("Multiple with no morpheme boundary") 
print(subset(roots, multiple == "first")$wiki_form)
print(subset(roots, multiple == "first")$predicted)

#create subset of roots with potential for only one fleeting vowel
single = droplevels(subset(roots, multiple == 'no'))

print("Number of single-root forms")
print(nrow(single))

print("Number of single-root lemmas")
print(levels(single$oes_lemma))

#create noun subset
nouns = droplevels(subset(single, pos == 'Nb'))

print("Distribution of single-root noun types vs. analogy")
print(table(nouns$type,nouns$analogy))

print("and without checking for analogy")
print(table(nouns$type))



