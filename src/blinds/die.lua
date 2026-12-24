SMODS.Blind {
    key = 'die',
    atlas = 'bgn_blinds',
    --atlas_table = 'ANIMATION_ATLAS',
    pos = { x = 0, y = 1 },
    attributes = { 'chance' },
    dollars = 5,
    mult = 2,
    boss = { min = 3, max = 10 },
    boss_colour = HEX('97DE84'),
    calculate = function(self, blind, context)
        if blind.disabled then return end
        
        if context.fix_probability then
            return {
                numerator = 0
            }
        end
    end,
    in_pool = function(self, args)
        if G.jokers then
            for _, joker in ipairs(G.jokers.cards or {}) do
                if joker:has_attribute('chance') then
                    return true
                end
            end
        end
        for _, playing_card in ipairs(G.playing_cards or {}) do
            if SMODS.has_enhancement(playing_card, 'm_lucky') or SMODS.has_enhancement(playing_card, 'm_glass') then
                return true
            end
        end
        return false
    end
}