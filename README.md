# Blacksmithing Assistant

**For World of Warcraft: Forever.** A small window that shows your next Blacksmithing step from 1 to 300, the bars, stones and other materials you need for the rest of the climb, the Blacksmith Hammer and the anvil each recipe needs, and all 417 Blacksmithing recipes of WoW Forever with their materials and where to get each plan.

## Features

- Detects your Blacksmithing skill and shows the current step of the route: the item to make, about how many are left, where to learn the recipe and the materials you need, with how many you already have.
- Shows the tools of the step: the Blacksmith Hammer (green when it is in your bags, red when it is not) and the anvil. While the Blacksmithing window is open, the anvil turns green when you stand next to one and red when you don't, as the game itself reports it. Recipes that need the Black Anvil of Blackrock Depths or a Master Forge say so.
- Says where to get each material: bars smelted with Mining (Bronze and Steel from two metals), stones and gems found while mining, grinding stones made with Blacksmithing, Blacksmithing and Trade Supplies vendors for flux and dyes, leather, cloth, elementals and more.
- Reminds you to train the next rank when you reach it, with the Blacksmithing trainers of your faction who teach it. In WoW Forever, Journeyman Blacksmiths teach Apprentice, Expert Blacksmiths teach Journeyman, Artisan Blacksmiths (Bengus Deepforge in Ironforge, Saru Steelfury in Orgrimmar) teach Expert, and only Brikk Keencraft in Booty Bay teaches Artisan.
- **To craft and wear yourself**: on the step page, up to 3 pieces to craft for your level and class, one per slot: weapons your class trains in, mail for Hunters and Shamans from level 40 and for Warriors and Paladins before 40, plate for Warriors and Paladins from level 40, and shields, with where to get the plans. Pieces you already have, or slots where you already wear something as good, are left out; known recipes and recipes that still give skill points come first.
- **Specializations**: explains how to become an Armorsmith or a Weaponsmith (from skill 200 and level 40) and then a Master Axesmith, Hammersmith or Swordsmith, with the quest givers and what to bring. Recipes that need a specialization are marked, and your own specialization is shown.
- **Shopping tab**: everything you still need from your skill to 300, with what you already have in your bags (and your bank once opened). The grinding stones the route uses are counted as stones to turn into grinding stones. A button hides what is ready.
- **Auction House prices**: each missing material shows what it costs at the Auction House, with the total for the current step and for the whole shopping list. Prices come from your own Auction House searches, from Gold Rush when it is installed (full scans), or from Auctionator or TSM. The tooltip shows the price of one unit, where it comes from and how old it is. Materials sold by a merchant (threads, dyes, salt, flux, vials, spices...) are left out. Can be turned off in the settings.
- **Recipes tab**: all 417 Blacksmithing recipes, with the skill they need, their materials and where to get each plan: trainer (the trainers who really teach it); vendor with faction and zone; monster with zone and level; quest with zone and level; container. Recipes you know are shown in green, and a button hides them.
- The 64 plans sold for Merchant's Favor at the camps of the Azeroth Commerce Authority (Alliance) and Durotar Supply and Logistics (Horde) show their Favor cost, the reputation they need and how to earn Merchant's Favor. Plans that need a reputation show the faction and the standing.
- Opens next to the profession window when you open Blacksmithing, and closes when you switch to another profession or close it. Once you have moved the window, it always reopens where you left it. You can turn this off in the settings.
- Item, recipe, specialization and zone names come from the game, so they appear in your client's language. The interface is in English and French.
- **Camp tab**: the camp objects of the profession (Sharpening Wheel (trainer, skill 20), Anvil (blueprint from Gilnid, The Deadmines, skill 140) and Master Forge (blueprint from Golem Lord Argelmach, Blackrock Depths, skill 300; its Golem Heart also drops from him)), whether you know each one, and its materials. Below, every reputation your recipes ask for: your standing, how much you still need, and how to gain it (repeatable turn-ins with the items and how many, quests and zones). Recipes sold against a reputation also show how much you still need.

## Commands

- `/forge`, `/bs` or `/blacksmithing`: show or hide the window
- `/forge list` or `/forge courses`: open the shopping tab
- **Prix à l'hôtel des ventes** : chaque composant qui manque affiche son prix à l'hôtel des ventes, avec le total pour l'étape en cours et pour toute la liste de courses. Les prix viennent de tes propres recherches à l'hôtel des ventes, de Gold Rush s'il est installé (relevés complets), ou d'Auctionator ou TSM. L'infobulle montre le prix d'une unité, d'où il vient et de quand il date. Les composants vendus par un marchand (fils, teintures, sel, flux, fioles, épices…) sont laissés de côté. Se désactive dans les réglages.
- `/forge recipes` or `/forge recettes`: open the recipes tab
- `/forge reset`: move the window back to its default position
- `/forge minimap` or `/forge minicarte`: show or hide the minimap button
- `/forge help` or `/forge aide`: list the commands

## Minimap button and settings

- A button sits around the minimap: left click opens or closes the window, right click opens the settings, and you can drag it around the minimap.
- Blacksmithing Assistant has its own page in the game menu: Options > AddOns > Blacksmithing Assistant. It has a checkbox for the minimap button and one for opening the window automatically.

## Notes

- The bank is only counted after you have opened it once in the session.
- The route follows Wowhead's Blacksmithing leveling guide for WoW Forever. Its plans come from the trainers, then Magnus Frostwake (Western Plaguelands) for Ebon Shiv and Ornate Thorium Handaxe, and Pexmit (Mount Hyjal) for Bold Dirk. Each step shows the tools named in its Wowhead tooltip.
- Recipes, materials and where to get each plan come from Wowhead's WoW Forever database (2 December 2026). The trainers come from Wowhead's Blacksmithing Overview for WoW Forever and from each trainer's own page.
- Some recipes are in Wowhead's database but have no source in WoW Forever yet (for example the Icebane set, the Scarlet Soldier's set, Champion's Legplates, Ironwood Blade, Greenhammer, Azerothium Legplates): they are left out until Wowhead lists where to get them.

## License

MIT. Made by Aipickk.

## Names in French

On a French client, the names of vendors, trainers, monsters, quests and containers are shown in French. They come from Wowhead's French WoW Forever pages and from the French World of Warcraft Classic database of pfQuest (github.com/shagu/pfQuest, MIT license).

## Fonts

The window uses Metamorphous and Zilla Slab, under the SIL Open Font License (license files in Media/Fonts).

---

# Assistant Forge

**Pour World of Warcraft: Forever.** Une petite fenêtre qui affiche ta prochaine étape de Forge de 1 à 300, les barres, pierres et autres composants nécessaires pour la suite, le Marteau de forgeron et l'enclume que demande chaque recette, et les 417 recettes de Forge de WoW Forever avec leurs composants et où trouver chaque plan.

## Fonctions

- Détecte ta compétence de Forge et affiche l'étape actuelle de la route : l'objet à fabriquer, à peu près combien il en reste, où apprendre la recette et les composants nécessaires, avec combien tu en as déjà.
- Affiche les outils de l'étape : le Marteau de forgeron (en vert s'il est dans tes sacs, en rouge sinon) et l'enclume. Quand la fenêtre de Forge est ouverte, l'enclume passe en vert si tu es à côté d'une enclume et en rouge sinon, comme le jeu l'indique lui-même. Les recettes qui demandent l'Enclume noire des Profondeurs de Rochenoire ou une Forge de maître le signalent.
- Dit où trouver chaque composant : barres fondues avec le Minage (bronze et acier à partir de deux métaux), pierres et gemmes trouvées en minant, pierres à aiguiser fabriquées en Forge, marchands de fournitures de forge et de métier pour le fondant et les teintures, cuir, tissu, élémentaires et plus encore.
- Te rappelle d'apprendre le rang suivant au bon moment, avec les maîtres forgerons de ta faction qui l'enseignent. Dans WoW Forever, les forgerons Compagnon enseignent Apprenti, les forgerons Expert enseignent Compagnon, les forgerons Artisan (Bengus Deepforge à Forgefer, Saru Steelfury à Orgrimmar) enseignent Expert, et seul Brikk Keencraft à Baie-du-Butin enseigne Artisan.
- **À fabriquer pour t'équiper** : sur la page de l'étape, jusqu'à 3 pièces à fabriquer pour ton niveau et ta classe, une par emplacement : armes que ta classe sait manier, mailles pour les Chasseurs et Chamans dès le niveau 40 et pour les Guerriers et Paladins avant 40, plaques pour les Guerriers et Paladins dès le niveau 40, et boucliers, avec où trouver les plans. Les pièces que tu as déjà, ou les emplacements où tu portes déjà aussi bien, sont écartés ; les recettes connues et celles qui donnent encore des points passent en premier.
- **Spécialisations** : explique comment devenir Fabricant d'armures ou Fabricant d'armes (dès 200 en Forge et au niveau 40), puis Maître fabricant de haches, de masses ou d'épées, avec les donneurs de quêtes et ce qu'il faut rapporter. Les recettes qui demandent une spécialisation sont signalées, et ta spécialisation s'affiche.
- **Onglet Courses** : tout ce qu'il te faut encore de ta compétence jusqu'à 300, avec ce que tu as déjà dans tes sacs (et ta banque une fois ouverte). Les pierres à aiguiser utilisées par la route sont comptées en pierres à transformer. Un bouton masque ce qui est prêt.
- **Onglet Recettes** : les 417 recettes de Forge, avec la compétence demandée, leurs composants et où trouver chaque plan : maître (ceux qui l'enseignent vraiment) ; vendeur avec sa faction et sa zone ; monstre avec sa zone et son niveau ; quête avec sa zone et son niveau ; conteneur. Les recettes connues sont en vert, et un bouton les masque.
- Les 64 plans vendus contre de la Faveur marchande aux camps de l'Administration commerciale d'Azeroth (Alliance) et des Transports logistiques Durotar (Horde) affichent leur coût en Faveur, la réputation demandée et comment gagner de la Faveur marchande. Les plans qui demandent une réputation affichent la faction et le niveau demandé.
- S'ouvre à côté de la fenêtre de métier quand tu ouvres la Forge, et se ferme quand tu passes à un autre métier ou que tu la fermes. Une fois que tu as déplacé la fenêtre, elle se rouvre toujours là où tu l'as laissée. Tu peux le désactiver dans les réglages.
- Les noms des objets, des recettes, des spécialisations et des zones viennent du jeu, dans la langue de ton client. L'interface est en français et en anglais.
- **Onglet Camp** : les objets de camp du métier (Meule à aiguiser (maître, compétence 20), Enclume (plan sur Gilnid, Les Mortemines, compétence 140) et Forge magistrale (plan sur le Seigneur golem Argelmach, Profondeurs de Rochenoire, compétence 300 ; son Cœur de golem tombe aussi sur lui)), si tu connais chacun, et ses composants. En dessous, chaque réputation que demandent tes recettes : où tu en es, combien il te manque et comment la gagner (objets à rendre en boucle et combien, quêtes et zones). Les recettes vendues contre une réputation indiquent aussi combien il te manque.

## Commandes

- `/forge`, `/bs` ou `/blacksmithing` : afficher ou cacher la fenêtre
- `/forge courses` ou `/forge list` : ouvrir l'onglet Courses
- `/forge recettes` ou `/forge recipes` : ouvrir l'onglet Recettes
- `/forge reset` : replacer la fenêtre à sa position de départ
- `/forge minicarte` ou `/forge minimap` : afficher ou cacher le bouton de la minicarte
- `/forge aide` ou `/forge help` : lister les commandes

## Bouton de la minicarte et réglages

- Un bouton se trouve autour de la minicarte : clic gauche pour ouvrir ou fermer la fenêtre, clic droit pour les réglages, et tu peux le faire glisser autour de la minicarte.
- Assistant Forge a sa page dans le menu du jeu : Options > AddOns > Assistant Forge. Elle contient une case pour le bouton de la minicarte et une pour l'ouverture automatique.

## Remarques

- La banque n'est comptée qu'après l'avoir ouverte une fois dans la session.
- La route suit le guide de la Forge de Wowhead pour WoW Forever. Ses plans viennent des maîtres, puis de Magnus Frostwake (Maleterres de l'Ouest) pour Ebon Shiv et Ornate Thorium Handaxe, et de Pexmit (mont Hyjal) pour Bold Dirk (noms anglais). Chaque étape affiche les outils indiqués dans son infobulle Wowhead.
- Les recettes, les composants et où trouver chaque plan viennent de la base WoW Forever de Wowhead (2 décembre 2026). Les maîtres viennent de la présentation de la Forge de Wowhead pour WoW Forever et de la page de chaque maître.
- Certaines recettes sont dans la base de Wowhead mais n'ont pas encore de source dans WoW Forever (par exemple l'ensemble Icebane, l'ensemble Scarlet Soldier's, Champion's Legplates, Ironwood Blade, Greenhammer, Azerothium Legplates ; noms anglais) : elles sont laissées de côté jusqu'à ce que Wowhead dise où les trouver.

## Licence

MIT. Fait par Aipickk.

## Noms en français

Sur un client français, les noms des vendeurs, des maîtres, des monstres, des quêtes et des conteneurs sont en français. Ils viennent des pages françaises WoW Forever de Wowhead et de la base française de World of Warcraft Classic de pfQuest (github.com/shagu/pfQuest, licence MIT).

## Polices

La fenêtre utilise Metamorphous et Zilla Slab, sous licence SIL Open Font License (fichiers de licence dans Media/Fonts).
