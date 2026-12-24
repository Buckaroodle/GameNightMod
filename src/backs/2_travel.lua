SMODS.Back {
    key = "travel",
    atlas = 'bgn_consumables',
    pos = { x = 6, y = 0 },
    config = { joker_slot = -1, voucher = 'v_crystal_ball', consumables = { 'c_bgn_hasbro', 'c_bgn_hasbro' } },
    unlocked = true,
    loc_vars = function(self, info_queue, back)
        return { vars = { self.config.joker_slot, localize{ type = 'name_text', key = self.config.voucher, set = 'Voucher' }, localize{ type = 'name_text', key = self.config.consumables[1], set = 'Spectral' } } }
    end,
    locked_loc_vars = function(self, info_queue, back)
        local other_name = localize('k_unknown')
        if G.P_CENTERS['b_bgn_pinochle'].unlocked then
            other_name = localize { type = 'name_text', set = 'Back', key = 'b_bgn_pinochle' }
        end

        return { vars = { other_name } }
    end,
    check_for_unlock = function(self, args)
        return args.type == 'win_deck' and get_deck_win_stake('b_bgn_pinochle') > 0
    end
}