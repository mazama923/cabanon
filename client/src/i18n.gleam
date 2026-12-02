import gleam/int

pub type Language {
  English
  French
}

pub fn from_code(code: String) -> Language {
  case code {
    "fr" -> French
    _ -> English
  }
}

pub fn code(language: Language) -> String {
  case language {
    English -> "en"
    French -> "fr"
  }
}

pub fn translate(language: Language, text: String) -> String {
  case language {
    English -> text
    French -> french_text(text)
  }
}

pub fn category(language: Language, value: String) -> String {
  case language {
    English -> value
    French ->
      case value {
        "Housing" -> "Logement"
        "Utilities" -> "Services"
        "Food" -> "Alimentation"
        "Transport" -> "Transport"
        "Insurance" -> "Assurance"
        "Subscriptions" -> "Abonnements"
        "Health" -> "Santé"
        "Childcare" -> "Garde d’enfants"
        "Other" -> "Autre"
        "Structure" -> "Structure"
        "Interior" -> "Intérieur"
        "Exterior" -> "Extérieur"
        custom -> custom
      }
  }
}

pub fn money(language: Language, cents: Int) -> String {
  let fractional = case cents % 100 < 10 {
    True -> "0" <> int.to_string(cents % 100)
    False -> int.to_string(cents % 100)
  }
  let separator = case language {
    English -> "."
    French -> ","
  }

  int.to_string(cents / 100) <> separator <> fractional <> " €"
}

pub fn decimal_separator(language: Language) -> String {
  case language {
    English -> "."
    French -> ","
  }
}

fn french_text(text: String) -> String {
  case text {
    "Version " -> "Version "
    "Demo build" -> "Version démo"
    "No expense items yet" -> "Aucune dépense pour le moment"
    "Add an expense to start the calculation." ->
      "Ajoutez une dépense pour commencer le calcul."
    "HOME FINANCES" -> "FINANCES DU FOYER"
    "SHARED BUDGET" -> "BUDGET PARTAGÉ"
    "Household expenses, " -> "Les dépenses du foyer, "
    "split with clarity." -> "réparties avec clarté."
    "Add household expenses and see the total and everyone's share." ->
      "Ajoutez les dépenses du foyer et visualisez le total ainsi que la part de chacun."
    "SHARE PER PERSON" -> "PART PAR PERSONNE"
    "PEOPLE IN HOUSEHOLD" -> "PERSONNES DANS LE FOYER"
    "Equal split for everyone" -> "Répartition égale entre tous"
    "TOTAL EXPENSES" -> "DÉPENSES TOTALES"
    "Before using account funds" -> "Avant déduction du solde du compte"
    "CURRENT ACCOUNT BALANCE" -> "SOLDE ACTUEL DU COMPTE"
    "Refresh this value after checking the shared account." ->
      "Actualisez ce montant après avoir vérifié le compte commun."
    "CONTRIBUTIONS NEEDED" -> "CONTRIBUTIONS À VERSER"
    "YOUR BUDGET" -> "VOTRE BUDGET"
    "Plan for " -> "Prévision pour "
    "New months reuse the last plan. Review variable estimates and update the account balance; this is a forecast, not actual spending." ->
      "Les nouveaux mois reprennent le dernier budget. Vérifiez les estimations variables et actualisez le solde du compte : il s’agit d’une prévision, pas des dépenses réelles."
    "Add an expense" -> "Ajouter une dépense"
    "Demo data stays in this browser session." ->
      "Les données de démonstration restent dans cette session du navigateur."
    "A shared budget everyone can understand." ->
      "Un budget commun que chacun peut comprendre."
    "Saving this month..." -> "Enregistrement du mois..."
    "Save this month" -> "Enregistrer ce mois"
    "Loading contribution history..." ->
      "Chargement de l’historique des contributions..."
    "No months archived yet" -> "Aucun mois archivé pour le moment"
    "Your saved monthly calculations will appear here." ->
      "Les calculs mensuels enregistrés apparaîtront ici."
    "SAVED MONTHS" -> "MOIS ENREGISTRÉS"
    "Budget history" -> "Historique du budget"
    "The previous plan is archived when the next month starts. You can also save a reviewed contribution snapshot here." ->
      "Le budget précédent est archivé au début du mois suivant. Vous pouvez aussi enregistrer ici un récapitulatif vérifié des contributions."
    "Month to archive" -> "Mois à archiver"
    "Select a year and month. If no picker appears, enter YYYY-MM, for example 2026-06." ->
      "Sélectionnez une année et un mois. Si aucun sélecteur n’apparaît, saisissez AAAA-MM, par exemple 2026-06."
    "Loading archived months..." -> "Chargement des mois archivés..."
    "Save a monthly snapshot to start comparing periods." ->
      "Enregistrez un récapitulatif mensuel pour comparer les périodes."
    "Scroll horizontally to see all comparison values." ->
      "Faites défiler horizontalement pour voir toutes les valeurs comparées."
    "Monthly contribution comparison" ->
      "Comparaison mensuelle des contributions"
    "Month" -> "Mois"
    "Expenses" -> "Dépenses"
    "Balance used" -> "Solde utilisé"
    "Contributions" -> "Contributions"
    "Base share / person" -> "Part de base par personne"
    "Compare months" -> "Comparer les mois"
    "Each change is measured against the closest earlier archived month." ->
      "Chaque évolution est comparée au mois archivé précédent le plus proche."
    "No extra-cent shares" -> "Aucun centime supplémentaire à répartir"
    "1 person pays +0.01 €" -> "1 personne paie 0,01 € de plus"
    "people pay +0.01 €" -> "personnes paient 0,01 € de plus"
    "First archived month" -> "Premier mois archivé"
    "vs previous: " -> "par rapport au précédent : "
    "No change" -> "Aucun changement"
    "Loading saved months..." -> "Chargement des mois enregistrés..."
    "Wait for the current household budget to load." ->
      "Attendez le chargement du budget actuel du foyer."
    "Choose a month to enable saving." ->
      "Choisissez un mois pour activer l’enregistrement."
    "Choose a valid month." -> "Choisissez un mois valide."
    "This month is already archived and cannot be replaced." ->
      "Ce mois est déjà archivé et ne peut pas être remplacé."
    "Enter at least one person in the household." ->
      "Saisissez au moins une personne dans le foyer."
    "Correct the invalid expense amounts before saving." ->
      "Corrigez les montants de dépense invalides avant l’enregistrement."
    "Enter a valid, non-negative account balance." ->
      "Saisissez un solde de compte valide et positif ou nul."
    "Saving this month's snapshot..." ->
      "Enregistrement du récapitulatif de ce mois..."
    "Ready to save. Later budget edits will not change this snapshot." ->
      "Prêt à être enregistré. Les modifications ultérieures du budget ne changeront pas ce récapitulatif."
    "No expenses recorded." -> "Aucune dépense enregistrée."
    "Variable estimate" -> "Estimation variable"
    "Fixed" -> "Fixe"
    "Unlabelled expense" -> "Dépense sans libellé"
    "People" -> "Personnes"
    "Total expenses" -> "Dépenses totales"
    "Balance remaining" -> "Solde restant"
    "Equal share" -> "Part égale"
    "Available balance: " -> "Solde disponible : "
    "No extra cent is needed." -> "Aucun centime supplémentaire nécessaire."
    "1 person pays one extra cent." -> "1 personne paie un centime de plus."
    "people pay one extra cent each." ->
      "personnes paient chacune un centime de plus."
    " to contribute" -> " à verser"
    "Main sections" -> "Sections principales"
    "Household" -> "Foyer"
    "Construction" -> "Travaux"
    "Loading category totals..." -> "Chargement des totaux par catégorie..."
    "Category totals will appear after your first entry." ->
      "Les totaux par catégorie apparaîtront après votre première saisie."
    "Loading your construction history..." ->
      "Chargement de l’historique des travaux..."
    "No construction costs yet" -> "Aucun coût de travaux pour le moment"
    "Add your first invoice or purchase to start building the real cost history." ->
      "Ajoutez votre première facture ou votre premier achat pour commencer l’historique des coûts réels."
    "Enter a date, a description, and a valid non-negative amount." ->
      "Saisissez une date, une description et un montant valide positif ou nul."
    "recorded cost" -> "coût enregistré"
    "recorded costs" -> "coûts enregistrés"
    "HOUSE PROJECT" -> "PROJET DE MAISON"
    "The real cost of your " -> "Le coût réel de votre "
    "A clear picture of what your home really costs." ->
      "Une vision claire du coût réel de votre maison."
    "home." -> "maison."
    "Keep a clear history of construction, interior, and exterior spending." ->
      "Suivez clairement les dépenses de structure, d’intérieur et d’extérieur."
    "TOTAL REAL COST" -> "COÛT TOTAL RÉEL"
    "COST BY CATEGORY" -> "COÛT PAR CATÉGORIE"
    "ADD TO HISTORY" -> "AJOUTER À L’HISTORIQUE"
    "Record a cost" -> "Enregistrer un coût"
    "Enter each purchase or invoice once, not each instalment." ->
      "Saisissez chaque achat ou facture une seule fois, pas chaque échéance."
    "Date" -> "Date"
    "Description" -> "Description"
    "Category" -> "Catégorie"
    "Amount" -> "Montant"
    "Use a comma or a dot for cents." ->
      "Utilisez une virgule ou un point pour les centimes."
    "Saving..." -> "Enregistrement..."
    "Add to history" -> "Ajouter à l’historique"
    "Manage categories" -> "Gérer les catégories"
    "Construction costs and categories are saved to PostgreSQL." ->
      "Les coûts des travaux et les catégories sont enregistrés dans PostgreSQL."
    "YOUR RECORDS" -> "VOS ENREGISTREMENTS"
    "Cost history" -> "Historique des coûts"
    "Newest entries appear first. Recorded costs are not deleted." ->
      "Les saisies les plus récentes apparaissent en premier. Les coûts enregistrés ne sont pas supprimés."
    "Corrected" -> "Corrigé"
    "Correct" -> "Corriger"
    "Check the date, description, category, amount, and reason." ->
      "Vérifiez la date, la description, la catégorie, le montant et le motif."
    "CORRECT ENTRY" -> "CORRIGER LA SAISIE"
    "Update this construction cost" -> "Modifier ce coût de travaux"
    "The previous values and your reason will remain in the history." ->
      "Les valeurs précédentes et votre motif resteront dans l’historique."
    "Reason for correction" -> "Motif de la correction"
    "Saving correction..." -> "Enregistrement de la correction..."
    "Save correction" -> "Enregistrer la correction"
    "Cancel" -> "Annuler"
    "Loading correction history..." ->
      "Chargement de l’historique des corrections..."
    "Correction history could not be loaded." ->
      "Impossible de charger l’historique des corrections."
    "No previous versions are recorded." ->
      "Aucune version précédente n’est enregistrée."
    "Previous version · " -> "Version précédente · "
    "New category" -> "Nouvelle catégorie"
    "This category already exists." -> "Cette catégorie existe déjà."
    "Add a category that fits the way you track your project." ->
      "Ajoutez une catégorie adaptée au suivi de votre projet."
    "Save category" -> "Enregistrer la catégorie"
    "Category totals appear when every amount is valid." ->
      "Les totaux par catégorie apparaissent lorsque tous les montants sont valides."
    "Category totals will appear as you add planned amounts." ->
      "Les totaux par catégorie apparaîtront à mesure que vous ajoutez des montants prévus."
    " of plan" -> " du budget"
    "Expense" -> "Dépense"
    "Remove" -> "Supprimer"
    "Remove this expense" -> "Supprimer cette dépense"
    "Expense type" -> "Type de dépense"
    "Enter a non-negative amount with up to two decimal places." ->
      "Saisissez un montant positif ou nul avec deux décimales au maximum."
    "e.g. 850.00" -> "ex. 850,00"
    "0.00" -> "0,00"
    "e.g. Rent" -> "ex. Loyer"
    "Share unavailable until the total is greater than €0.00." ->
      "Part indisponible tant que le total n’est pas supérieur à 0,00 €."
    " of planned expenses" -> " des dépenses prévues"
    "Enter a non-negative account balance." ->
      "Saisissez un solde de compte positif ou nul."
    " remains after expenses." -> " restent après les dépenses."
    " applied to expenses." -> " utilisés pour les dépenses."
    "No account balance applied." -> "Aucun solde du compte utilisé."
    "Enter household size to calculate the remaining balance." ->
      "Saisissez le nombre de personnes du foyer pour calculer le solde restant."
    "Fix expense amounts to calculate the balance." ->
      "Corrigez les montants des dépenses pour calculer le solde."
    "Enter household size to calculate contributions." ->
      "Saisissez le nombre de personnes du foyer pour calculer les contributions."
    "After applying the available balance." ->
      "Après déduction du solde disponible."
    "Enter at least one person." -> "Saisissez au moins une personne."
    "Check invalid expense amounts." ->
      "Vérifiez les montants de dépense invalides."
    "Check the account balance." -> "Vérifiez le solde du compte."
    "Enter the household size to see each share." ->
      "Saisissez le nombre de personnes du foyer pour voir la part de chacun."
    "The split is exact to the cent." ->
      "La répartition tombe juste au centime."
    "1 person will pay €0.01 extra to balance the split." ->
      "1 personne paiera 0,01 € de plus pour équilibrer la répartition."
    "people will pay €0.01 extra to balance the split." ->
      "personnes paieront 0,01 € de plus pour équilibrer la répartition."
    "Loading comparison with the previous month..." ->
      "Chargement de la comparaison avec le mois précédent..."
    "Previous-month comparison is unavailable." ->
      "La comparaison avec le mois précédent est indisponible."
    "No saved plan for " -> "Aucun budget enregistré pour "
    "; comparison unavailable." -> "; comparaison indisponible."
    "Comparison unavailable: the previous month's total was " ->
      "Comparaison indisponible : le total du mois précédent était de "
    "Correct expense amounts to compare with " ->
      "Corrigez les montants des dépenses pour les comparer à "
    " vs " -> " par rapport à "
    "Comparison unavailable: the previous month's total was €0.00." ->
      "Comparaison indisponible : le total du mois précédent était de 0,00 €."
    "Construction data could not be loaded. Check that the server and PostgreSQL are running, then reload." ->
      "Impossible de charger les données des travaux. Vérifiez que le serveur et PostgreSQL fonctionnent, puis rechargez la page."
    "The cost could not be saved. Your entries are still here; check the server and database, then try again." ->
      "Impossible d’enregistrer le coût. Vos saisies sont conservées ; vérifiez le serveur et la base de données, puis réessayez."
    "The category could not be saved. Your entry is still here; check the server and database, then try again." ->
      "Impossible d’enregistrer la catégorie. Votre saisie est conservée ; vérifiez le serveur et la base de données, puis réessayez."
    "Contribution history could not be loaded. Check the server and database, then reload." ->
      "Impossible de charger l’historique des contributions. Vérifiez le serveur et la base de données, puis rechargez la page."
    "This month could not be archived. Your current budget is unchanged; check the server and try again." ->
      "Impossible d’archiver ce mois. Votre budget actuel est inchangé ; vérifiez le serveur et réessayez."
    "The correction could not be saved. The original entry is unchanged; check the server and try again." ->
      "Impossible d’enregistrer la correction. La saisie d’origine reste inchangée ; vérifiez le serveur et réessayez."
    "History (" -> "Historique ("
    "Language" -> "Langue"
    "English" -> "Anglais"
    "Français" -> "Français"
    "e.g. Foundation work" -> "ex. Travaux de fondation"
    "e.g. Landscaping" -> "ex. Aménagement paysager"
    "e.g. The invoice amount was entered incorrectly" ->
      "ex. Le montant de la facture a été mal saisi"
    "Remove the expense " -> "Supprimer la dépense "
    "people · " -> "personnes · "
    other -> other
  }
}
