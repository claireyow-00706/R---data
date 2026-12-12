
#readline "Flavour Preferences": when click on source, 
#will prompt user to enter its flavour preferences
flavour_options <- readline("Flavor Preferences: ")

#readline "caffine_preferences": user will be prompted to enter preferences
caffine_options <- readline("Caffine Preferences: ")

#if user entered light and No for flavour and caffine then will print chamomile as output
#cat produces a cleaner output whereas print will have [1] in front of output
#\n entered behind chamomile to ensure that output is on a new line
if(flavour_options == "Light" & caffine_options == "No"){
  cat("Chamomile\n")
}

if(flavour_options == "Light" & caffine_options == "Yes") {
  cat("Green Tea\n")
}

if(flavour_options == "Bold" & caffine_options == "No") { 
  cat("Rooibos Tea\n")
}

if(flavour_options == "Bold" & caffine_options == "Yes") {
  cat("Black Tea\n")
}


dessert_options <- readline("dessert preferences: ")

if(dessert_options == "sweet") {
  cat("Cake\n")
}

if(dessert_options == "mildly sweet") {
  cat("pudding\n")
}



