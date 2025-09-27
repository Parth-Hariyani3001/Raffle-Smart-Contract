-include .env

.PHONY: all test deploy

build :; forge build

test :; forge test

deploy-sepolia:
	forge script script/DeployRaffle.s.sol \
		--rpc-url $(SEPOLIA_RPC_URL) \
		--account my_account \
		--broadcast \
		--verify \
		--etherscan-api-key $(ETHERSCAN_API_KEY) -vvvv

install :; forge install cyfrin/foundry-devops && forge install smartcontractkit/chainlink-brownie-contracts && forge install foundry-rs/forge-std && forge install transmissions11/solmate@v6
