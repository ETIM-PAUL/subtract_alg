/// Interface representing `HelloContract`.
/// This interface allows modification and retrieval of the contract balance.
#[starknet::interface]
pub trait ISubtractionAlgorithm<TContractState> {
    /// Increase contract balance.
    fn subtract(ref self: TContractState, a: felt252, b: felt252);
    /// Retrieve result.
    fn get_result(self: @TContractState) -> felt252;
}

/// Simple contract for subtracting two numbers.
#[starknet::contract]
mod SubtractionAlgorithm {
    use starknet::storage::{StoragePointerReadAccess, StoragePointerWriteAccess};

    #[storage]
    struct Storage {
        result: felt252,
    }

    #[abi(embed_v0)]
    impl SubtractionAlgorithmImpl of super::ISubtractionAlgorithm<ContractState> {
        fn subtract(ref self: ContractState, a: felt252, b: felt252) {
            self.result.write(a - b);
        }

        fn get_result(self: @ContractState) -> felt252 {
            self.result.read()
        }
    }
}
