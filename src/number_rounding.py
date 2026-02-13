def round_number(number, decimals):
    if decimals == 0:
        return str(int(round(number)))
    else:
        return str(round(number, decimals))
