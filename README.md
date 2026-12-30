# Chess Client + Server implementation in Odin
## Gameplay Visuals (WIP, will likely change)
<img width="800" height="299" alt="odinChessGameplay" src="https://github.com/user-attachments/assets/82c790a2-6f63-49e7-b10f-f5315f002b9b" />

## How to run
### Will provide binaries when game is complete, for now:
1. Install Odin
2. Perform the following from the repository directory
3. Start the server `cd server && odin run .`
4. Start client 1 `cd client && odin run .`
5. Start client 2 `cd client && odin run .`

## Current Progress
### Move Logic
- [x] General piece movement
- [x] Castling
- [x] Turns
- [x] King can't move to dangerous tiles
- [ ] En passant
- [ ] Check/Checkmate
### Network
- [x] Basic communication/sync
- [x] Move validation
- [ ] Invalid move correction on client
- [ ] Read TCP as stream instead of expecting every packet to be complete (Done for server but not client)
- [ ] Complete protocol
### Visuals
- [x] Board
- [x] Pieces
- [x] Flipped board for black
- [ ] Scale UI with screen (stretches for now instead of keeping aspect ratio)
- [ ] Final possible moves visuals
### Misc
- [ ] Restructure code
