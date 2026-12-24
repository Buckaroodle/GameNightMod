SMODS.Joker {
    key = 'dance',
    atlas = 'bgn_joker_sprites',
    attributes = {
        'economy',
        'hand_type'
    },
    --unlocked = false,
    pos = {
        x = 7,
        y = 3
    },
    config = {
        extra = {
            money = 2,
        }
    },
    rarity = 2,
    cost = 7,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.money,
            }
        }
    end,
    calculate = function(self, card, context)
        if context.hand_drawn then
            -- get array of ranked cards (removes unranked cards to save time)
            local all_cards = {}
            for i = 1, #G.hand.cards do
                if not SMODS.has_no_rank(G.hand.cards[i]) then
                    all_cards[#all_cards+1] = G.hand.cards[i]
                end
            end
            -- get array of most played hand type
            local highest_hand_types = {}
            local most_played_hand_number = 0
            for hand_key, hand in pairs(G.GAME.hands) do
                if hand.played == most_played_hand_number then
                    highest_hand_types[#highest_hand_types+1] = hand_key
                elseif hand.played > most_played_hand_number then
                    most_played_hand_number = hand.played
                    --print(hand.played .. ' ' .. hand_key)
                    highest_hand_types = {}
                    highest_hand_types[#highest_hand_types+1] = hand_key
                end
                --print(hand_key .. hand.played)
            end
            -- use most played hand type to determine operation
            local most_played_hand_type_found = false
            --print(#highest_hand_types)
            for i = 1, #highest_hand_types do
                local hand_type = highest_hand_types[i]
                --print(hand_type)
                -- high card
                if hand_type == 'High Card' then
                    if #all_cards > 0 then
                        most_played_hand_type_found = true
                    end
                end
                -- pair
                if hand_type == 'Pair' then
                    local ranks = {}
                    for i, playing_card in ipairs(all_cards) do
                        if ranks[playing_card:get_id()] then
                            most_played_hand_type_found = true
                        end
                        ranks[playing_card:get_id()] = true
                    end
                end
                -- two pair
                if hand_type == 'Two Pair' then
                    local ranks = {}
                    for i, playing_card in ipairs(all_cards) do
                        if ranks[playing_card:get_id()] then
                            ranks[playing_card:get_id()] = ranks[playing_card:get_id()] + 1
                        else
                            ranks[playing_card:get_id()] = 1
                        end
                    end
                    local ranks_with_two = 0
                    for i = 1, #ranks do
                        if ranks[i] then
                            if ranks[i] >= 2 then
                                ranks_with_two = ranks_with_two + 1 
                            end
                        end
                    end
                    if ranks_with_two >= 2 then
                        most_played_hand_type_found = true
                    end
                end
                -- three of a kind
                if hand_type == 'Three of a Kind' then
                    local ranks = {}
                    for _, playing_card in ipairs(all_cards) do
                        if ranks[playing_card:get_id()] then
                            ranks[playing_card:get_id()] = ranks[playing_card:get_id()] + 1
                        else
                            ranks[playing_card:get_id()] = 1
                        end
                    end
                    for i, rank in pairs(ranks) do
                        if rank >= 3 then
                            most_played_hand_type_found = true
                        end
                    end
                end
                -- straight
                if hand_type == 'Straight' then
                    local four_fingers, shortcut = next(SMODS.find_card("j_four_fingers")), next(SMODS.find_card("j_shortcut"))
                    local ranks, in_array, ace_found = {}, {}, false
                    for i, playing_card in ipairs(all_cards) do
                        if not in_array[playing_card:get_id()] then
                            in_array[playing_card:get_id()] = true
                            ranks[#ranks+1] = playing_card:get_id()
                            if playing_card:get_id() == 14 then
                                ace_found = true
                            end
                        end
                    end
                    table.sort(ranks)
                    local current_rank = nil
                    local cards_in_run = 1
                    for _, rank in ipairs(ranks) do
                        if current_rank then
                            if rank - current_rank <= ((shortcut and 2) or 1) then
                                cards_in_run = cards_in_run + 1
                                --print(cards_in_run)
                                if cards_in_run >= ((four_fingers and 4) or 5) then
                                    print('true!')
                                    most_played_hand_type_found = true
                                end
                            else
                                cards_in_run = 1
                                --print('reset!')
                            end
                        end
                        current_rank = rank
                    end
                    if ace_found then
                        ranks[#ranks] = 1
                        table.sort(ranks)
                        for i, rank in ipairs(ranks) do
                            if current_rank then
                                if rank - current_rank <= ((shortcut and 2) or 1) then
                                    cards_in_run = cards_in_run + 1
                                    if cards_in_run >= ((four_fingers and 4) or 5) then
                                        most_played_hand_type_found = true
                                    end
                                else
                                    cards_in_run = 1
                                end
                            end
                            current_rank = rank
                        end
                    end
                    --print(most_played_hand_type_found)
                end

                -- flush
                if hand_type == 'Flush' then
                    local spades, hearts, clubs, diamonds = 0, 0, 0, 0
                    local four_fingers = next(SMODS.find_card("j_four_fingers"))
                    local target_number = (four_fingers and 4) or 5
                    for i, playing_card in ipairs(all_cards) do
                        if playing_card:is_suit("Spades") then
                            spades = spades + 1
                            if spades >= target_number then
                                most_played_hand_type_found = true
                            end
                        end
                        if playing_card:is_suit("Hearts") then
                            hearts = hearts + 1
                            if hearts >= target_number then
                                most_played_hand_type_found = true
                            end
                        end
                        if playing_card:is_suit("Clubs") then
                            clubs = clubs + 1
                            if clubs >= target_number then
                                most_played_hand_type_found = true
                            end
                        end
                        if playing_card:is_suit("Diamonds") then
                            diamonds = diamonds + 1
                            if diamonds >= target_number then
                                most_played_hand_type_found = true
                            end
                        end
                    end
                end
                -- full house
                if hand_type == 'Full House' then
                    local ranks = {}
                    for i, playing_card in ipairs(all_cards) do
                        if ranks[playing_card:get_id()] then
                            ranks[playing_card:get_id()] = ranks[playing_card:get_id()] + 1
                        else
                            ranks[playing_card:get_id()] = 1
                        end
                    end
                    local rank_with_two, rank_with_three = false, false
                    for i, rank in pairs(ranks) do
                        if rank >= 3 then
                            if rank_with_three or rank_with_two then
                                most_played_hand_type_found = true
                            end
                            rank_with_three = true
                        elseif rank == 2 then
                            if rank_with_three then
                                most_played_hand_type_found = true
                            end
                            rank_with_two = true
                        end
                    end
                end
                -- four of a kind
                if hand_type == 'Four of a Kind' then
                    local ranks = {}
                    for i, playing_card in ipairs(all_cards) do
                        if ranks[playing_card:get_id()] then
                            ranks[playing_card:get_id()] = ranks[playing_card:get_id()] + 1
                        else
                            ranks[playing_card:get_id()] = 1
                        end
                    end
                    for i, rank in pairs(ranks) do
                        if rank >= 4 then
                            most_played_hand_type_found = true
                        end
                    end
                end
                -- straight flush (warning: can cause lag spikes with large hand sizes)
                if hand_type == 'Straight Flush' then
                    if #all_cards >= 5 then
                        local combination = {}
                        for i = 1, #all_cards - 4 do
                            combination[1] = all_cards[i]
                            for j = i + 1, #all_cards - 3 do
                                combination[2] = all_cards[j]
                                for k = j + 1, #all_cards - 2 do
                                    combination[3] = all_cards[k]
                                    for l = k + 1, #all_cards - 1 do
                                        combination[4] = all_cards[l]
                                        for m = l + 1, #all_cards do
                                            combination[5] = all_cards[m]
                                            if G.FUNCS.get_poker_hand_info(combination) == 'Straight Flush' then
                                                most_played_hand_type_found = true
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                -- five of a kind
                if hand_type == 'Five of a Kind' then
                    local ranks = {}
                    for i, playing_card in ipairs(all_cards) do
                        if ranks[playing_card:get_id()] then
                            ranks[playing_card:get_id()] = ranks[playing_card:get_id()] + 1
                        else
                            ranks[playing_card:get_id()] = 1
                        end
                    end
                    for i, rank in pairs(ranks) do
                        if rank >= 5 then
                            most_played_hand_type_found = true
                        end
                    end
                end
                -- flush house
                if hand_type == 'Flush House' then
                    local spades, hearts, clubs, diamonds = {}, {}, {}, {}
                    for _, playing_card in ipairs(all_cards) do
                        if playing_card:is_suit("Spades") then
                            spades[#spades+1] = playing_card
                        end
                        if playing_card:is_suit("Hearts") then
                            hearts[#hearts+1] = playing_card
                        end
                        if playing_card:is_suit("Clubs") then
                            clubs[#clubs+1] = playing_card
                        end
                        if playing_card:is_suit("Diamonds") then
                            diamonds[#diamonds+1] = playing_card
                        end
                    end
                    local suit = spades
                    for i = 1, 4 do
                        local ranks = {}
                        for i, playing_card in ipairs(suit) do
                            if ranks[playing_card:get_id()] then
                                ranks[playing_card:get_id()] = ranks[playing_card:get_id()] + 1
                            else
                                ranks[playing_card:get_id()] = 1
                            end
                        end
                        local rank_with_two, rank_with_three = false, false
                        for i, rank in pairs(ranks) do
                            if rank >= 3 then
                                if rank_with_three or rank_with_two then
                                    most_played_hand_type_found = true
                                end
                                rank_with_three = true
                            elseif rank == 2 then
                                if rank_with_three then
                                    most_played_hand_type_found = true
                                end
                                rank_with_two = true
                            end
                        end
                        if suit == spades then
                            suit = hearts
                        elseif suit == hearts then
                            suit = clubs
                        elseif suit == clubs then
                            suit = diamonds
                        end
                    end
                end
                -- flush five
                if hand_type == 'Flush Five' then
                    local spades, hearts, clubs, diamonds = {}, {}, {}, {}
                    for _, playing_card in ipairs(all_cards) do
                        if playing_card:is_suit("Spades") then
                            spades[#spades+1] = playing_card
                        end
                        if playing_card:is_suit("Hearts") then
                            hearts[#hearts+1] = playing_card
                        end
                        if playing_card:is_suit("Clubs") then
                            clubs[#clubs+1] = playing_card
                        end
                        if playing_card:is_suit("Diamonds") then
                            diamonds[#diamonds+1] = playing_card
                        end
                    end
                    local suit = spades
                    for i = 1, 4 do
                        local ranks = {}
                        for _, playing_card in ipairs(suit) do
                            if ranks[playing_card:get_id()] then
                                ranks[playing_card:get_id()] = ranks[playing_card:get_id()] + 1
                            else
                                ranks[playing_card:get_id()] = 1
                            end
                        end
                        for _, rank in pairs(ranks) do
                            if rank >= 5 then
                                most_played_hand_type_found = true
                            end
                        end
                        if suit == spades then
                            suit = hearts
                        elseif suit == hearts then
                            suit = clubs
                        elseif suit == clubs then
                            suit = diamonds
                        end
                    end
                end
            end
            -- give money if hand type is absent
            if most_played_hand_type_found == false then
                return {
                    dollars = card.ability.extra.money
                }
            end
        end
    end
}