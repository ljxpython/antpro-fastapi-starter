import { request } from '@umijs/max';

export interface Item {
  id: number;
  name: string;
  created_at: string;
}

export interface ItemCreatePayload {
  name: string;
}

export async function fetchItems(options?: Record<string, any>) {
  return request<Item[]>('/api/items', {
    method: 'GET',
    ...(options || {}),
  });
}

export async function createItem(data: ItemCreatePayload, options?: Record<string, any>) {
  return request<Item>('/api/items', {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
    },
    data,
    ...(options || {}),
  });
}
