import type { Principal } from "@icp-sdk/core/principal";
export interface Some<T> {
    __kind__: "Some";
    value: T;
}
export interface None {
    __kind__: "None";
}
export type Option<T> = Some<T> | None;
export interface ContactInquiry {
    name: string;
    email: string;
    message: string;
    phone: string;
}
export interface backendInterface {
    getAllContacts(): Promise<Array<ContactInquiry>>;
    getAllContactsByEmail(): Promise<Array<ContactInquiry>>;
    submitContactInquiry(name: string, email: string, phone: string, message: string): Promise<void>;
}
