SMODS.Joker {
    key = 'faceblindness',
    atlas = 'bgn_joker_sprites',
    attributes = {
        'face',
        'passive'
    },
    pos = {
        x = 8,
        y = 2
    },
    rarity = 2,
    cost = 7,
}

local is_face_ref = Card.is_face
function Card:is_face(from_boss, ...)
    if next(SMODS.find_card("j_bgn_faceblindness")) then
        return false
    end
    return is_face_ref(self, from_boss, ...)
end