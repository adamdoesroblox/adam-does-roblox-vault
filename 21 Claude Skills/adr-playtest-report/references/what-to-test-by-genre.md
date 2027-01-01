# What to test by game type

Pick 2-4 rows that fit. Write the expected number before you test.

## Doors, pads and speed (any game)
- Step on the pad, then walk through the door. "Open" as a setting isn't proof, walking through is. Hold W straight at it: in our test the walk tool went around it and called that a success.
- Come back after it closes, and after a reset. It works a second time.
- Read WalkSpeed on the server at the first spawn and after a reset. Both are the number you planned.

## Simulator (click or collect, sell, upgrade)
- Collect until the bag is full, then try to collect more. Nothing extra is added.
- Sell twice in a row. The second sale gives 0.
- Buy an upgrade with 1 coin too few. No upgrade, no coins lost.
- Rebirth. The right things reset and the right things stay.

## Tycoon
- Step on a buy pad you can't afford, then on one you can.
- Buy something, reset the character, and check it's still there.
- Stand on the collector twice quickly. The money is paid once.
- Walk onto a plot that belongs to someone else. Needs two players: Server & Clients.

## Obby
- Touch a checkpoint, then reset. You come back at that checkpoint.
- Touch an earlier checkpoint. Progress doesn't go backwards.
- Fall into the void. You respawn within a few seconds.
- Try to skip a stage by walking around it.

## Round-based (minigames, survival)
- Watch two full rounds. The second one starts cleanly, with no leftovers from the first.
- Reset during a round. You count as out and the round can still end.
- Join while a round is running. Needs two players: Server & Clients.
- Check what happens when too few players are left.

## Combat
- Hit the target once. Health goes down once, by the right amount, on the server.
- Attack from too far away. No damage.
- Spam the attack. The cooldown holds.
- Die while attacking. No errors after respawn.

## Pets, eggs and spins
- Open one with exactly enough coins, and with 1 coin too few.
- Open one with a full inventory.
- Press the button five times fast. You pay and receive the same number of times.
- Compare the odds on screen with the odds in the script.

## Shops and menus
- Open and close every menu twice. Only one is open at a time.
- Press the X and check that the game can be controlled again.
- Look at a small phone size in the Device Simulator. No text is cut off and nothing sits under the jump button.

## Saving
- Change something, stop, play again, and check the value on the server. Studio only saves when Experience Settings > Security > "Enable Studio Access to API Services" is on.
- Never test saving against the live game's data. Use a separate test game.
