--[[SMODS.Joker {
    key = 'cuttle',
    atlas = 'placeholders',
    attributes = {
        
    },
    --unlocked = false,
    pos = {
        x = 2,
        y = 0
    },
    config = {
        extra = {
            two_string = ''
        }
    },
    rarity = 2,
    cost = 7,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.two_string,
                card.ability.extra.three_string,
                card.ability.extra.four_string
            }
        }
    end,
    calculate = function(self, card, context)
        if context.before and #context.full_hand == 1 then
            local id = context.other_card:get_id()
            if id == 2 then
                -- destroy 2 random cards held in hand
            elseif id == 3 then
                -- 1 in 3 chance to create a Planet card of your most played hand
            elseif id == 4 then
                -- remove this card's enhancement and give it to 4 random cards held in hand
            elseif id == 5 then
                -- add $5 of sell value to a random joker
            elseif id == 6 then
                -- 1 in 6 chance to disable the current boss blind
            elseif id == 7 then
                -- convert 7 random cards held in hand to the suit of this card
            elseif id == 8 then
                -- earn between $1 and $8
            elseif id == 9 then
                -- set hand size to 9 for the rest of the run
            elseif id == 10 then
                -- destroy the rightmost joker and earn $10
            end
        end
    end,
    update = function(self, card, dt)
        if G.CONTROLLER.hovering.target == card and card.ability.time then
            card.ability.time = card.ability.time + 1
            print(card.ability.time)
            if card.ability.time >= 100 then
                card.ability.extra.two_string = 'TEST 1'
                card.ability.extra.three_string = 'TEST 2'
                card.ability.extra.four_string = 'TEST 3'
            end
        else
            card.ability.time = 0
        end
    end
}]]