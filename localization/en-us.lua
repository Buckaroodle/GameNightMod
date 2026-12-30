return {
    descriptions = {
        Joker = {
            j_bgn_bettelmann = {
                name = 'Bettelmann',
                text = {
                    {
                        '{C:green}#1# in #2#{} chance',
                        'to give {C:chips}+#3#{} chips'
                    },{
                        '{C:inactive}Art by voxdafox'
                    }
                }
            },
            j_bgn_draw4wild = {
                name = 'Draw 4 Wild',
                text = {
                    '{C:attention}+#1#{} hand size',
                    'for every {C:attention}#2# Wild Cards',
                    'in your full deck',
                    "{C:inactive}(Currently {C:attention}+#3#{C:inactive} hand size){}",
                    '{C:inactive}(Max of {C:attention}+#4#{C:inactive}){}'
                }
            },
            j_bgn_applestoapples = {
                name = 'Apples to Apples',
                text = {
                    'If played hand is a {C:attention}Pair{}',
                    'and contains exactly {C:attention}2{} cards,',
                    'convert the {C:attention}left{} card',
                    'into the {C:attention}right{} card'
                }
            },
            j_bgn_stand = {
                name = 'Stand',
                text = {
                    'If all cards {C:attention}held in hand',
                    'are {C:attention}different ranks,',
                    'each one scores {C:mult}+#1#{} Mult',
                    --'equal to the number of',
                    --'cards held in hand'
                }
            },
            j_bgn_assassin = {
                name = 'Assassin',
                text = {
                    'This Joker gains {C:mult}+#2#{} Mult',
                    "per {C:attention}consecutive{} hand",
                    "played without",
                    "a scoring {C:attention}#3#{}",
                    "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult)",
                    "{s:0.8}Rank changes every round"
                }
            },
            j_bgn_pegboard = {
                name = "Pegboard",
                text = {
                    {
                        'This Joker gains {C:chips}+#2#{} chips',
                        'for every {C:attention}combination{} of',
                        'played cards {C:attention}totaling 15',
                        '{C:inactive}(Currently {C:chips}+#1#{C:inactive} chips)'
                    },{
                        '{C:attention}Jacks, Queens, and',
                        '{C:attention}Kings{}{C:inactive} are each worth {C:attention}10,',
                        '{C:attention}Aces{}{C:inactive} are worth {C:attention}1'
                    }
                }
            },
            j_bgn_scoundrel = {
                name = "Scoundrel",
                text = {
                    'This Joker gains {X:mult,C:white}X#2#{} Mult',
                    'per {C:attention}consecutive{} hand played',
                    '{C:attention}weaker{} than your last played hand',
                    '{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult)',
                    '{C:inactive}Last played hand was a #3#'
                }
            },
            j_bgn_garbage = {
                name = "Garbage",
                text = {
                    'This Joker gains {C:chips}+#2#{} chips',
                    'for every {C:attention}consecutive{}',
                    '{C:attention}10{} {C:inactive}[#4#]{} cards discarded',
                    'without a {C:attention}face card',
                    '{C:inactive}(Currently {C:chips}+#1#{C:inactive} chips)'
                }
            },
            j_bgn_trafficlight = {
                name = "Traffic Light",
                text = {
                    {
                        '{X:mult,C:white}X#3#{} Mult when',
                        'light is {C:green}green,',
                        '{C:green}#1# in #2#{} chance',
                        'after each hand played',
                        'to turn {C:red}red{}',
                        '{C:inactive}#6#'
                    },{
                        'A {C:attention}#4#{} must be',
                        'played to turn light',
                        'back to {C:green}green'
                    }
                }
            },
            j_bgn_newrule = {
                name = "New Rule",
                text = {
                    'Adds {C:green}#1# and #2#',
                    'to the left and right',
                    'sides of all {C:green}probabilities',
                    '{C:inactive}(ex: {C:green}1 in 4{} -> {C:green}#3# in #4#{})',
                    '{C:inactive}Values change each Ante',
                }
            },
            j_bgn_mermaid = {
                name = "Mermaid",
                text = {
                    'Earn {C:money}$#1#{} for each',
                    'card {C:attention}held in hand',
                    'of the {C:attention}suit{} you have',
                    'the {C:attention}most{} of at',
                    'the end of round'
                }
            },
            j_bgn_dominanttrait = {
                name = "Dominant Trait",
                text = {
                    {
                      '{X:mult,C:white}X#1#{} Mult'
                    },{
                        'When {C:attention}Boss Blind{} is defeated,',
                        'a random {C:attention}Joker{} becomes {C:red}Eternal',
                    }
                }
            },
            j_bgn_scoutandshow = {
                name = "Scout & Show",
                text = {
                    'After scoring,',
                    'return a random scored card',
                    '{C:attention}back to your hand'
                }
            },
            j_bgn_freecell = {
                name = "Free Cell",
                text = {
                    'This Joker gives',
                    '{C:dark_edition}+#1#{} Joker slot',
                    'when a {C:dark_edition}Negative{} Joker',
                    'is sold or destroyed',
                    '{C:inactive}(Currently {C:dark_edition}+#2#{C:inactive} slots)',
                    '{C:inactive}(Max of {C:dark_edition}+#3#{C:inactive}){}'
                },
                unlock = {
                    'Have at least',
                    '{C:attention}1{} {C:dark_edition}Negative{} Joker',
                    "from {C:attention}Buck's Game Night"
                }
            },
            j_bgn_palace = {
                name = "Palace",
                text = {
                    'If only {C:attention}1{} card',
                    'is discarded,',
                    'all cards {C:attention}held in hand',
                    'move to your {C:attention}discards'
                }
            },
            j_bgn_doubleletterscore = {
                name = "Double Letter Score",
                text = {
                    '{C:chips}+#1#{} chips for each',
                    '{C:attention}letter{} in all Joker {C:attention}names',
                    '{C:inactive}(Currently {C:chips}+#2#{C:inactive} chips)'
                }
            },
            j_bgn_foundationpile = {
                name = "Foundation Pile",
                text = {
                    'If a single {C:attention}#3#{} is discarded,',
                    'this Joker gains {C:mult}+#2#{} Mult',
                    '{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult)',
                    '{s:0.8}Rank increases every successful discard'
                }
            },
            j_bgn_parkplace = {
                name = "Park Place",
                text = {
                    {
                        '{C:mult}+#1#{} Mult',
                    },{
                        '{X:mult,C:white}X#2#{} Mult',
                        'if {C:attention}Boardwalk{} is owned'
                    }
                }
            },
            j_bgn_boardwalk = {
                name = "Boardwalk",
                text = {
                    {
                        '{C:mult}+#1#{} Mult',
                    },{
                        '{X:mult,C:white}X#2#{} Mult',
                        'if {C:attention}Park Place{} is owned'
                    }
                }
            },
            j_bgn_tilejoker = {
                name = "Tile Joker",
                text = {
                    {
                        'If the scored cards',
                        'in the {C:attention}first hand{} of round',
                        'total {C:attention}#1# or greater,',
                        'level up {C:attention}#2#'
                    },{ 
                        '{C:attention}Jacks, Queens, and',
                        '{C:attention}Kings{}{C:inactive} are each worth {C:attention}10,',
                        '{C:attention}Aces{}{C:inactive} are worth {C:attention}11'
                    }
                    
                }
            },
            j_bgn_blindnil = {
                name = 'Blind Nil',
                text = {
                    {
                        '{C:chips}+#1#{} chips'
                    },{
                        'First hand each round',
                        'is {C:attention}drawn face down'
                    }
                }
            },
            j_bgn_routecard = {
                name = 'Route Card',
                text = {
                    'This Joker gains {X:mult,C:white}X#2#{} Mult',
                    'if played hand contains a {C:attention}#7#',
                    'and contains the ranks {C:attention}#5#{} and {C:attention}#6#{}',
                    '{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult)',
                    '{s:0.8}Ranks change every round'
                }
            },
            j_bgn_dobble = {
                name = 'Dobble',
                text = {
                    'Cards drawn from the deck',
                    'will be {C:attention}different{} ranks',
                    'from cards held in hand',
                    '{s:0.8,C:inactive}(if possible)'
                }
            },
            j_bgn_cardczar = {
                name = 'Card Czar',
                text = {
                    'Gives 1 random {C:attention}scored card',
                    'a random {C:attention}edition',
                    'at end of round'
                }
            },
            j_bgn_gradedcard = {
                name = 'Graded Card',
                text = {
                    'Debuffs Joker on the {C:attention}right,',
                    'Gives {C:mult}Mult{} equal to',
                    'triple its {C:attention}sell value',
                    '{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult)'
                }
            },
            j_bgn_memory = {
                name = 'Memory',
                text = {
                    'All scoring cards',
                    'played {C:attention}face down',
                    'gain a {C:attention}random {C:dark_edition}Edition',
                    '{C:inactive,s:0.85}(Negative excluded)'
                }
            },
            j_bgn_hungryhippo = {
                name = 'Hungry Hippo',
                text = {
                    'When {C:attention}Blind{} is selected,',
                    '{C:red}destroy{} all {C:attention}Food Jokers{} and',
                    'gain {X:mult,C:white}X#2#{} Mult for each',
                    'card destroyed',
                    '{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult)',
                }
            },
            j_bgn_mancala = {
                name = 'Mancala',
                text = {
                    'All {C:attention}Stone Cards{}',
                    'held in hand count',
                    'in scoring'
                }
            },
            j_bgn_detective = {
                name = 'Detective',
                text = {
                    {
                        'Each played {C:attention}#2#',
                        'of {C:attention}#3#{} gives',
                        '{X:mult,C:white}X#1#{} Mult if poker',
                        'hand is a {C:attention}#4#'
                    },{
                        '{C:inactive}Art by voxdafox'
                    }
                }
            },
            j_bgn_taboo = {
                name = 'Taboo',
                text = {
                    '{C:attention}Debuffed{} Jokers',
                    'and playing cards',
                    'give {X:mult,C:white}X#1#{} Mult'
                },
                unlock = {
                    'Play a hand',
                    'consisting of',
                    '{C:attention}5 debuffed{} cards'
                }
            },
            j_bgn_storedenergy = {
                name = 'Stored Energy',
                text = {
                    '{C:chips}+#1#{} chips for',
                    'each {C:attention}played{} card',
                    'that does not score'
                }
            },
            j_bgn_slamwich = {
                name = 'Ratscrew',
                text = {
                    {
                        'Scoring cards retrigger',
                        'additional times equal to',
                        'the number of {C:attention}unscoring{} cards',
                        'next to them'
                    }
                },
                unlock = {
                    'Play {C:attention}40{} cards',
                    'that do not score',
                    '{C:inactive}[#1#]'
                }
            },
            j_bgn_ur = {
                name = 'Ur',
                text = {
                    'This Joker has a',
                    '{C:green}#1# in #2#{} chance',
                    'to gain {X:mult,C:white}X#3#{} Mult',
                    'at end of round',
                    '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult)'
                },
                unlock = {
                    "{E:1,s:1.3}?????",
                }
            },
            j_bgn_bananasplit = {
                name = 'Banana Split',
                text = {
                    '{C:mult}+#3#{} Mult',
                    '{C:green}#1# in #2#{} chance to {C:attention}halve{}',
                    '{C:mult}Mult{} at end of round'
                }
            },
            j_bgn_chutesandladders = {
                name = 'Chutes & Ladders',
                text = {
                    'This Joker gains {C:chips}+#4#{} chips',
                    'per card scored,',
                    '',
                    '{C:green}#1# in #2#{} chance to {C:attention}halve',
                    'chips each hand played',
                    '{C:inactive}(Currently {C:chips}+#3#{C:inactive} chips)'
                },
                unlock = {
                    'Win a run with',
                    "at least {C:attention}1{} Joker",
                    "from {C:attention}Buck's Game Night"
                }
            },
            j_bgn_othello = {
                name = 'Othello',
                text = {
                    {
                        'If the {C:attention}first{} and {C:attention}last{} card',
                        'of the scoring hand',
                        'are the {C:attention}same suit,',
                        '{C:attention}convert{} all scoring cards',
                        'to that suit'
                    },{
                        '{C:inactive}Art by Hackakat'
                    }
                }
            },
            j_bgn_phases = {
                name = 'Phases',
                text = {
                    'This Joker gains {C:mult}+#2#{} Mult',
                    'for each {C:attention}unique{} poker hand',
                    'played this ante',
                    '{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult)',
                    '{s:0.8,C:inactive}Poker hands played this ante:'
                }
            },
            j_bgn_chancellor = {
                name = 'Chancellor',
                text = {
                    'This Joker gains {C:chips}+#2#{} chips',
                    'for each card {C:attention}taken{} or {C:attention}used{}',
                    'from a {C:attention}Booster Pack{}, resets',
                    'when a pack is {C:attention}skipped',
                    '{C:inactive}(Currently {C:chips}+#1#{C:inactive} chips)'
                },
                unlock = {
                    'Open {C:attention}25{} Booster Packs',
                    '{C:inactive}[#1#]'
                }
            },
            j_bgn_yacht = {
                name = 'Yacht',
                text = {
                    'Earn {C:money}$#1#{} if shop is left',
                    'without being {C:attention}rerolled'
                },
                unlock = {
                    'Win a run {C:red}without',
                    '{C:attention}rerolling{} the shop'
                }
            },
            j_bgn_timelessclassic = {
                name = 'Timeless Classic',
                text = {
                    'Scoring cards with the',
                    'same {C:attention}enhancement{}',
                    'each give {C:money}$#1#{}'
                }
            },
            j_bgn_patolli = {
                name = 'Patolli',
                text = {
                    'Earn {C:money}money{} equal to',
                    'the {C:attention}level{} of your',
                    'played hand'
                },
                unlock = {
                    "{E:1,s:1.3}?????",
                }
            },
            j_bgn_cavitysam = {
                name = 'Cavity Sam',
                text = {
                    'This Joker gains {X:mult,C:white}X#1#{} Mult',
                    'per {C:attention}Hole Punched Card{}',
                    'removed from your deck',
                    '{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)'
                }
            },
            j_bgn_crazyeights = {
                name = 'Crazy 8s',
                text = {
                    '{C:green}#1# in #2#{} chance',
                    'for each scoring {C:attention}8{}',
                    'to add a random {C:attention}enhanced',
                    '{C:attention}playing card{} to your hand'
                }
            },
            j_bgn_twister = {
                name = 'Twister',
                text = {
                    '{C:purple}Purple{} and {C:blue}Blue{} Seal effects',
                    'trigger when scored,',
                    '{C:red}Red{} and {C:gold}Gold{} Seal effects',
                    'trigger while held in hand'
                },
                unlock = {
                    'Have at least {C:attention}1{} of',
                    'each base game {C:attention}Seal',
                    'in your deck'
                }
            },
            j_bgn_poorlydrawnjoker = {
                name = 'Poorly Drawn Joker',
                text = {
                    '{C:attention}+1{} hand size',
                    'for each empty {C:attention}Joker{} slot',
                    '{C:inactive}(Currently {C:attention}+#1#{C:inactive} hand size){}'
                }
            },
            j_bgn_defuse = {
                name = 'Defuse',
                text = {
                    'After skipping {C:attention}#1#{} blinds,',
                    'sell this card to instantly',
                    '{C:attention}win{} the blind,',
                    '{C:inactive}(Currently {C:attention}#2#{C:inactive}/#1#)'
                },
                unlock = {
                    "{C:red}Lose{} a run to a {C:attention}Boss Blind",
                    "from {C:attention}Buck's Game Night"
                }
            },
            j_bgn_handandfoot = {
                name = 'Hand and Foot',
                text = {
                    '{C:blue}+#1#{} hand',
                    '{C:attention}+#2#{} consumable slot'
                }
            },
            j_bgn_root = {
                name = 'Law of Root',
                text = {
                    'Gives {C:mult}Mult{} equal to the',
                    '{C:attention}square root{} of current chips',
                }
            },
            j_bgn_queensgambit = {
                name = "Queen's Gambit",
                text = {
                    'If played hand contains',
                    'a single scoring {C:attention}Queen{},',
                    '{C:red}destroy{} the {C:attention}rightmost{} card',
                    'held in hand',
                }
            },
            j_bgn_guesswho = {
                name = 'Guess Who?',
                text = {
                    'Does your Joker',
                    '#2#{C:attention}#3#{}#4#?',
                    'If so, that Joker',
                    'gives {X:mult,C:white}X#1#{} Mult',
                    '{s:0.8}Question changes every round'
                },
                unlock = {
                    'Win a run with at least',
                    "at least {C:attention}3{} Jokers",
                    "from {C:attention}Buck's Game Night"
                }
            },
            j_bgn_shutthebox = {
                name = 'Shut The Box',
                text = {
                    'Create a {C:attention}Voucher Tag{} when all',
                    'card {C:attention}ranks{} have scored',
                    '{C:inactive}Unscored ranks:'
                }
            },
            j_bgn_safetyzone = {
                name = 'Safety Zone',
                text = {
                    'The {C:attention}leftmost 2{} Jokers',
                    'cannot be {C:attention}debuffed',
                    'or {C:red}destroyed'
                }
            },
            j_bgn_inagrove = {
                name = 'In A Grove',
                text = {
                    'Scoring cards give {C:chips}chips',
                    'equal to the {C:attention}highest-scoring rank,',
                    'if scoring hand contains a {C:attention}5,',
                    'scoring cards instead give {C:mult}Mult',
                    'equal to the {C:attention}lowest-scoring rank.'
                }
            },
            j_bgn_blackjack = {
                name = 'Blackjack',
                text = {
                    {
                        'This Joker gains {C:chips}+#1#{} chips',
                        'if sum of scoring cards',
                        'is exactly {C:attention}21',
                        '{C:inactive}(Currently {C:chips}+#2#{C:inactive} chips)',
                    },{
                        '{C:attention}Jacks, Queens, and',
                        '{C:attention}Kings{}{C:inactive} are each worth {C:attention}10,',
                        '{C:attention}Aces{}{C:inactive} are worth {C:attention}1{} {C:inactive}or{} {C:attention}11'
                    }
                },
                unlock = {
                    'Play a {C:attention}5-card{} hand',
                    'that contains only',
                    '{C:attention}Jacks{} of {C:spades}Spades{} or {C:clubs}Clubs{}'
                }
            },
            j_bgn_fishwish = {
                name = 'Fish Wish',
                text = {
                    {
                        '{C:green}#1# in #2#{} chance for cards',
                        'in {C:attention}Standard Packs{} to be',
                        'the same rank as the most',
                        '{C:attention}prevalent rank{} in your deck'
                    },{
                        '{C:inactive}Art by F404'
                    }
                }
            },
            j_bgn_omen = {
                name = 'Omen',
                text = {
                    'Create a {C:spectral}Spectral{} card when',
                    '{C:attention}Blind{} is selected, {C:green}#1# in #2#{} chance',
                    'this card is {C:red}destroyed{} at end of round',
                    '{C:green}Odds{} increase by {C:attention}#3#{} each round'
                },
                unlock = {
                    'Succeed in {C:attention}5{} {C:green}probabilities',
                    'in a row'
                }
            },
            j_bgn_oldmaid = {
                name = 'Old Maid',
                text = {
                    'Creates a {C:legendary}Legendary{} Joker',
                    'when {C:attention}destroyed{}. This Joker',
                    '{C:red}cannot{} be sold'
                }
            },
            j_bgn_admiral = {
                name = 'Admiral',
                text = {
                    '{C:red}Destroys{} all discarded',
                    '{C:attention}Hole-Punched{} cards'
                },
                unlock = {
                    'Have at least',
                    '{C:attention}5 Hole-Punched{} cards',
                    'removed from your deck',
                    'at the same time'
                }
            },
            j_bgn_kingme = {
                name = 'King Me!',
                text = {
                    'Converts all scoring cards',
                    'to {C:attention}Kings{} on {C:attention}last{} hand of round'
                }
            },
            j_bgn_azulejos = {
                name = 'Azulejos',
                text = {
                    '{C:red}-#1#{} discard each round,',
                    'draw all {C:attention}discarded{} cards',
                    'to your hand on',
                    '{C:attention}last{} hand of round'
                },
                unlock = {
                    'Discard {C:attention}50',
                    '{C:attention}Gold{} and {C:attention}Steel{} cards',
                    '{C:inactive}[#1#]'
                }
            },
            j_bgn_revolution = {
                name = 'Revolution',
                text = {
                    'If a hand containing',
                    'a {C:attention}Four of a Kind{} has',
                    'been played this round, each',
                    'played {C:attention}2, 3, 4,{} and {C:attention}5',
                    'gives {X:mult,C:white}X#1#{} Mult',
                    '{C:inactive}#2#{}'
                }
            },
            j_bgn_hazard = {
                name = 'Hazard',
                text = {
                    'Retrigger all',
                    'played {C:attention}#2#s',
                    '{C:inactive,s:0.8}Rank changes every round,',
                    '{C:inactive,s:0.8}decided by pair of dice'
                }
            },
            j_bgn_dance = {
                name = 'Dance!',
                text = {
                    'After drawing cards,',
                    'earn {C:money}$#1#{} if your hand',
                    'does {C:red}not{} contain your',
                    'most played {C:attention}hand type'
                }
            },
            j_bgn_morris = {
                name = 'Morris',
                text = {
                    'If hand contains {C:attention}#1# Jacks,',
                    '{C:red}destroy{} the {C:attention}rightmost{} card',
                    'held in hand and all cards',
                    'in your deck of that {C:attention}rank'
                },
                unlock = {
                    "{E:1,s:1.3}?????",
                }
            },
            j_bgn_polygon = {
                name = 'Polygon',
                text = {
                    'If hand contains only {C:attention}6s,',
                    '{C:green}#1# in #2#{} chance for',
                    'all scoring cards to',
                    'gain {C:dark_edition}Polychrome',
                }
            },
            j_bgn_landlord = {
                name = 'Landlord',
                text = {
                    {
                      '{X:mult,C:white}X#1#{} Mult'
                    },{
                        'When {C:attention}Boss Blind{} is defeated,',
                        'a random {C:attention}Joker{} becomes {C:money}Rental',
                    }
                }
            },
            j_bgn_maj = {
                name = 'Maj',
                text = {
                    '{C:attention}+#1#{} hand size,',
                    '{C:red}discard limit',
                    'set to {C:attention}1'
                }
            },
            j_bgn_catgoatnarwhalgorilla = {
                name = 'Cat Goat Narwhal Gorilla',
                text = {
                    'Scoring {C:attention}#2#{} give {C:chips}+#1#{} chips',
                    '{s:0.8}Suit rotates after any card scores',
                    '{C:inactive,s:0.8}Spades -> Hearts -> Clubs -> Diamonds'
                }
            },
            j_bgn_cootie = {
                name = 'Cootie',
                text = {
                    'When {C:attention}Blind{} is selected,',
                    'gives one of these at random:',
                    '{C:blue}+#1#{} Hand',
                    '{C:red}+#1#{} Discard',
                    '{C:attention}+#1#{} hand size'
                }
            },
            j_bgn_cherryo = {
                name = 'Cherry-O',
                text = {
                    {
                        '{X:mult,C:white}X#1#{} Mult',
                        'If a playing card',
                        'is {C:red}destroyed{},',
                        'this card is {C:red}destroyed'
                    },{
                        '{C:inactive}Art by Clankk'
                    }
                }
            },
            j_bgn_conveyorbeltsushi = {
                name = 'Conveyor Belt Sushi',
                text = {
                    '{C:attention}#1#{} free {C:green}Rerolls',
                    'in the shop'
                }
            },
            j_bgn_wavelength = {
                name = 'Wavelength',
                text = {
                    'Each played {C:attention}#5#{} gives {C:mult}+#1#{} Mult,',
                    'nearby ranks give {C:mult}+#2#{} or {C:mult}+#3#{} Mult',
                    '{C:inactive,s:0.8}Rank changes every round',
                }
            },
            j_bgn_simonsays = {
                name = 'Simon Says',
                text = {
                    'Copies the ability of',
                    'adjacent {C:attention}Jokers{} if',
                    'Joker slots are {C:red}not{} full',
                }
            },
            j_bgn_hangman = {
                name = 'Hangman',
                text = {
                    {
                        'Increases the',
                        'selection limit for',
                        '{C:attention}The Hanged Man{} by {C:attention}1'
                    },{
                        'Creates {C:attention}The Hanged Man',
                        'when {C:attention}Boss Blind{} is defeated',
                        '{C:inactive}(Must have room)'
                    }
                },
                unlock = {
                    'Use {C:attention}The Hanged Man{}',
                    'a total of {C:attention}15{} times',
                    '{C:inactive}[#1#]'
                }
            },
            j_bgn_redrocker = {
                name = 'Red Rocker',
                text = {
                    {
                        'Increases the',
                        'selection limit',
                        'for {C:attention}Strength{} by {C:attention}2'
                    },{
                        'Creates {C:attention}Strength{} when',
                        '{C:attention}Boss Blind{} is defeated',
                        '{C:inactive}(Must have room)'
                    }
                },
                unlock = {
                    'Use {C:attention}Strength{} a total',
                    'of {C:attention}10{} times',
                    '{C:inactive}[#1#]'
                }
            },
            j_bgn_dysentery = {
                name = 'Dysentery',
                text = {
                    {
                        'Increases the',
                        'selection limit',
                        'for {C:attention}Death{} by {C:attention}1'
                    },{
                        'Creates {C:attention}Death{} when',
                        '{C:attention}Boss Blind{} is defeated',
                        '{C:inactive}(Must have room)'
                    }
                },
                unlock = {
                    'Use {C:attention}Death{} a total',
                    'of {C:attention}20{} times',
                    '{C:inactive}[#1#]'
                }
            },
            j_bgn_tinder = {
                name = 'Tinder',
                text = {
                    {
                        'Increases the',
                        'selection limit',
                        'for {C:attention}Squeezers{} by {C:attention}1'
                    },{
                        'Creates {C:attention}Squeezers{} when',
                        '{C:attention}Boss Blind{} is defeated',
                        '{C:inactive}(Must have room)'
                    }
                },
                unlock = {
                    'Use {C:attention}Squeezers{} a total',
                    'of {C:attention}5{} times',
                    '{C:inactive}[#1#]'
                }
            },
            j_bgn_dead_hand = {
                name = 'Ghost Hand',
                text = {
                    'When a card is {C:red}destroyed{},',
                    'gain {C:blue}+1{} Hand this round'
                }
            },
            j_bgn_spider = {
                name = 'The Spider',
                text = {
                    'If {C:attention}poker hand{} is a {C:attention}Straight Flush{},',
                    'every played {C:attention}card{} permanently gains',
                    '{C:mult}+#1#{} Mult when scored'
                }
            },
            j_bgn_cuttle = {
                name = 'Cuttle',
                text = {
                    'If played hand has only 1 numerical card,',
                    'the rank of the card dictates the effect',
                    '{C:inactive}Hover over this card for 5 seconds',
                    '{C:inactive}to see all possible effects',
                    '#1#',
                    '#2#',
                    '#3#'
                }
            },
            j_bgn_squop = {
                name = 'Squop',
                text = {
                    'All cards in {C:attention}Standard Packs{}',
                    'will have a random {C:attention}seal'
                }
            },
            j_bgn_justone = {
                name = 'Just One',
                text = {
                    'Scoring cards',
                    'permanently gain {C:mult}+#1#{} Mult'
                }
            },
            j_bgn_golf = {
                name = 'Golf',
                text = {
                    '{C:chips}+#1#{} Chips if scoring',
                    'hand contains',
                    '{C:attention}2{} or more cards'
                }
            },
            j_bgn_tictactoe = {
                name = 'Tic-Tac-Toe',
                text = {
                    '{C:chips}+#1#{} Chips if scoring',
                    'hand contains',
                    '{C:attention}3{} or more cards'
                }
            },
            j_bgn_connectfour = {
                name = 'Connect Four',
                text = {
                    '{C:mult}+#1#{} Mult if scoring',
                    'hand contains',
                    '{C:attention}4{} or more cards'
                }
            },
            j_bgn_gomoku = {
                name = 'Gomoku',
                text = {
                    '{C:mult}+#1#{} Mult if scoring',
                    'hand contains {C:attention}5{} cards'
                }
            },
            j_bgn_faceblindness = {
                name = 'Face Blindness',
                text = {
                    'All cards are',
                    '{C:red}not{} considered {C:attention}face{} cards'
                }
            }
        },

        Back = {
            b_bgn_pinochle = {
                name = 'Frontloaded Deck',
                text = {
                    "Start run with {C:attention}2{} copies",
                    "of the ranks {C:attention}9 - Ace",
                    "",
                    "{C:blue}#1#{} hand",
                    "{C:red}#2#{} discard",
                    "every round",
                    "",
                    '{C:inactive,s:0.85}Art by mintycreamfluff'
                }
            },
            b_bgn_stocked = {
                name = 'Stocked Deck',
                text = {
                    '{C:attention}+1{} card slot in shop',
                    '{C:attention}+1{} voucher slot in shop',
                    '{C:attention}+1{} pack slot in shop',
                    '',
                    'Reroll cost does not reset each shop'
                },
                unlock = {
                    "Win a run with",
                    "{C:attention}#1#{}",
                    "on any difficulty",
                }
            },
            b_bgn_onlyhands = {
                name = 'Freestyle Deck',
                text = {
                    '{C:purple}6{} Hands/Discards',
                    'Hands and discards use',
                    'the same counter'
                },
                unlock = {
                    "Win a run with",
                    "{C:attention}#1#{}",
                    "on any difficulty",
                }
            },
            b_bgn_antique = {
                name = 'Antique Deck',
                text = {
                    'Start run with {C:attention}Old Maid'
                },
                unlock = {
                    "Destroy the",
                    "{C:attention}Old Maid{}"
                }
            },
            b_bgn_travel = {
                name = 'Travel Deck',
                text = {
                    '{C:attention}#1#{} Joker slot',
                    'Start run with the',
                    '{C:tarot,T:v_crystal_ball}#2#{} voucher',
                    'and {C:attention}2{} copies of {C:spectral,T:c_bgn_hasbro}#3#'
                },
                unlock = {
                    "Win a run with",
                    "{C:attention}#1#{}",
                    "on any difficulty",
                }
            }
        },

        Tarot = {
            c_bgn_bicycle = {
                name = 'The Bicycle',
                text = {
                    '{C:green}#1# in #2#{} chance to add',
                    'a random {C:dark_edition}Edition{} to',
                    'a random {C:attention}card{} in your hand',
                }
            },
            c_bgn_fournier = {
                name = 'Fournier',
                text = {
                    'Enhances {C:attention}#1#{} selected cards',
                    'with the same {C:attention}random enhancement'
                }
            },
            c_bgn_aristocrat = {
                name = 'The Aristocrat',
                text = {
                    'Creates 1 random',
                    '{C:tarot}Tarot{} or {C:planet}Planet{} card',
                    'with {C:dark_edition}Foil{} or {C:dark_edition}Holographic{} edition',
                }
            },
            c_bgn_squeezers = {
                name = 'Squeezers',
                text = {
                    'Changes rank of {C:attention}#1#{} selected cards',
                    'to the {C:attention}average{} of both ranks'
                }
            },
            c_bgn_congress = {
                name = 'Congress',
                text = {
                    'Gives {C:money}$#2#{} per card of',
                    'the {C:attention}most prevalent rank{} in',
                    'your deck {C:inactive}(Max of {C:money}$#3#{C:inactive})',
                    '{C:inactive}(Currently {C:money}$#1#{C:inactive})',
                }
            },
            c_bgn_bee = {
                name = 'The Bee',
                text = {
                    'Enhances {C:attention}#1#{} selected cards',
                    'to {C:attention}Hole Punched Cards'
                }
            },
            c_bgn_hoyle = {
                name = 'Hoyle',
                text = {
                    'Enhances {C:attention}#1#{} selected card',
                    'to {C:attention}Chance Cards'
                }
            },
            c_wheel_of_fortune = {
                name = 'The Wheel of Fortune',
                text = {
                    "{C:green}#1# in #2#{} chance to add",
                    "a random {C:dark_edition}Edition",
                    "to a random {C:attention}Joker",
                    "{C:inactive,s:0.85}(Negative and Mini excluded)"
                }
            }
        },

        Spectral = {
            c_bgn_oink = {
                name = 'Oink',
                text = {
                    "Add a {C:green}Chance Seal{}",
                    "to {C:attention}1{} selected",
                    "card in your hand",
                }
            },
            c_bgn_asmodee = {
                name = 'Asmodee',
                text = {
                    "Destroys {C:attention}3{} random cards in hand,",
                    "enhances all remaining cards",
                    "with a {C:attention}random enhancement"
                }
            },
            c_bgn_kosmos = {
                name = 'Kosmos',
                text = {
                    "Select up to {C:attention}5{} cards,",
                    "convert all selected cards into",
                    "a {C:attention}random{} selected card"
                }
            },
            c_bgn_daysofwonder = {
                name = 'Days of Wonder',
                text = {
                    "{C:green}#1# in #2#{} chance to create",
                    "a {C:dark_edition}Negative{} copy of a random {C:attention}Joker"
                }
            },
            c_bgn_hasbro = {
                name = 'Hasbro',
                text = {
                    'Add {C:dark_edition}Mini{} to',
                    'a random {C:attention}Joker{}',
                    '{C:inactive}(Must have room)'
                }
            },
            c_aura = {
                name = 'Aura',
                text = {
                    "Add a random {C:dark_edition}Edition{} to",
                    "{C:attention}#1#{} selected card in hand",
                    "{C:inactive,s:0.85}(Negative excluded)",
                }
            }
        },

        Enhanced = {
            m_bgn_holepunched = {
                name = 'Hole Punched Card',
                text = {
                    'When {C:attention}discarded{}, this card is',
                    'removed for the rest of the {C:attention}Ante',
                    'Earn {C:money}$1{} per removed card',
                    'at end of round'
                }
            },
            --[[m_bgn_chance = {
                name = 'Chance Card',
                text = {
                    '{C:green}+#1#{} to both sides',
                    'of all {C:green}probabilities',
                    'while this card',
                    'stays in hand'
                }
            }]]
        },

        Edition = {
            e_bgn_lenticular = {
                name = 'Lenticular',
                text = {
                    '{X:2,C:1}#6##5#{}#7#',
                    '{C:inactive,s:0.85}Effect changes with',
                    '{C:inactive,s:0.85}card position'
                }
            },
            e_bgn_wee = {
                name = 'Mini',
                text = {
                    'Goes in a',
                    'consumable slot'
                }
            }
        },

        Tag = {
            tag_bgn_lenticular = {
                name = 'Lenticular Tag',
                text = {
                    'Next base edition shop',
                    'Joker is free and',
                    'becomes {C:dark_edition}Lenticular'
                }
            },
            tag_bgn_mini = {
                name = 'Mini Tag',
                text = {
                    'Next base edition shop',
                    'Joker is free and',
                    'becomes {C:dark_edition}Mini'
                }
            }
        },

        Other = {
            bgn_chance_seal = {
                name = 'Chance Seal',
                text = {
                    '{C:green}+#1#{} to both sides',
                    'of all {C:green}probabilities',
                    'while this card',
                    'stays in hand'
                },
                --label = misc.labels[chance:lower()..'_seal']
            }
            --[[bgn_chance_seal = {
                name = 'Chance Seal',
                description = descriptions.Other[key:lower()..'_seal']
            }]]
        },

        Blind = {
            bl_bgn_meeple = {
                name = 'The Meeple',
                text = {
                    'Played cards are shuffled',
                    'before scoring'
                }
            },
            bl_bgn_die = {
                name = 'The Die',
                text = {
                    'All probabilities',
                    'are set to 0'
                }
            },
            bl_bgn_domino = {
                name = 'The Domino',
                text = {
                    'All Aces and 2s',
                    'are debuffed'
                }
            },
            bl_bgn_checker = {
                name = 'The Checker',
                text = {
                    'All cards will',
                    'only trigger once'
                }
            },
            bl_bgn_pawn = {
                name = 'The Pawn',
                text = {
                    'All enhanced cards',
                    'are drawn face down'
                }
            },
            bl_bgn_robber = {
                name = 'The Robber',
                text = {
                    'One third of the',
                    'cards in your deck are',
                    'automatically discarded'
                }
            },
            bl_bgn_auburnhourglass = {
                name = 'Auburn Hourglass',
                text = {
                    'Debuffs an additional',
                    'Joker after each hand,',
                    'left to right'
                }
            },
            bl_bgn_man = {
                name = 'The Man',
                text = {
                    'Applies a random sticker',
                    'to a Joker each hand',
                }
            },
            bl_bgn_tile = {
                name = 'The Tile',
                text = {
                    'Face cards are',
                    'drawn last',
                }
            },
            bl_bgn_ship = {
                name = 'The Ship',
                text = {
                    'On even/odd hands, set',
                    'base Chips/Mult to 1,',
                }
            },
            bl_bgn_hotel = {
                name = 'The Hotel',
                text = {
                    'Lose $1 per level',
                    'of poker hand played'
                }
            },
            bl_bgn_miniature = {
                name = 'The Miniature',
                text = {
                    'Decreases the rank of',
                    '3 cards held in hand',
                    'after each hand'
                }
            },
            bl_bgn_peg = {
                name = 'The Peg',
                text = {
                    'Enhanced cards have',
                    'a #1# in #2# chance to',
                    'lose their enhancement'
                }
            },
            bl_bgn_counter = {
                name = 'The Counter',
                text = {
                    'If card value is',
                    '30 or above,',
                    'hand will not score',
                    '(JQK = 10, A = 11)'
                }
            },
            bl_bgn_troop = {
                name = 'The Troop',
                text = {
                    'Even/odd cards are drawn',
                    'face down on even/odd hands,',
                }
            },
            bl_bgn_icterinerack = {
                name = 'Icterine Rack',
                text = {
                    'Draw twice',
                    'your hand size,',
                    'you cannot draw',
                    'any more cards'
                }
            },
            bl_bgn_spinner = {
                name = 'The Spinner',
                text = {
                    'Lose $5 when any',
                    'probability fails'
                }
            },
            bl_bgn_wink = {
                name = 'The Wink',
                text = {
                    'Cards with seals',
                    'are drawn last'
                }
            },
            bl_bgn_wisteriawedge = {
                name = 'Wisteria Wedge',
                text = {
                    'Before each hand,',
                    '5 cards will be',
                    'automatically played,',
                    'adding to Blind requirement'
                }
            },
            bl_bgn_stone = {
                name = 'The Stone',
                text = {
                    '1 in 3 chance for',
                    'scoring cards to',
                    'turn into Stone cards'
                }
            },
            bl_bgn_buzzer = {
                name = 'The Buzzer',
                text = {
                    'Playing a',
                    '#1# destroys',
                    'all scoring cards'
                }
            },
            bl_bgn_token = {
                name = 'The Token',
                text = {
                    'Debuffs a Joker',
                    'for every $20 you have',
                    'entering this Blind'
                }
            },
            bl_bgn_marble = {
                name = 'The Marble',
                text = {
                    'Cards played this Ante',
                    'are drawn face down'
                }
            },
            bl_bgn_car = {
                name = 'The Car',
                text = {
                    'All cards held in hand',
                    'get debuffed'
                }
            },
            bl_bgn_block = {
                name = 'The Block',
                text = {
                    'Each hand type must be',
                    'stronger than the last',
                }
            }
        },
        Voucher = {
            v_hone = {
                name = 'Hone',
                text = {
                    'Cards with {C:dark_edition}editions',
                    'appear {C:attention}#1#X{} more often'
                }
            },
            v_glow_up = {
                name = 'Glow Up',
                text = {
                    'Cards with {C:dark_edition}editions',
                    'appear {C:attention}#1#X{} more often'
                }
            }
        }
    },

    misc = {
        dictionary = {
            bgn_plus_tag = '+1 Tag',
            bgn_inactive = 'Currently inactive',
            bgn_active = 'Active!',
            bgn_leftcompat = '< compatible',
            bgn_leftincompat = '< incompatible',
            bgn_rightcompat = 'compatible >',
            bgn_rightincompat = 'incompatible >',
            bgn_greenlight = 'Green Light!',
            bgn_redlight = 'Red Light!'
        },
        labels = {
            bgn_chance_seal = 'Chance Seal',
            bgn_lenticular = 'Lenticular',
            bgn_wee = 'Mini'
        }
    }
}
