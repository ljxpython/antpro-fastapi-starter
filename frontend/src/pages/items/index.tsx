import { PageContainer } from '@ant-design/pro-components';
import { Button, Card, Input, List, Space, Typography, message } from 'antd';
import { useCallback, useEffect, useState } from 'react';

import { createItem, fetchItems } from '@/services/items';
import type { Item } from '@/services/items';

const ItemsPage = () => {
  const [items, setItems] = useState<Item[]>([]);
  const [loading, setLoading] = useState(false);
  const [submitting, setSubmitting] = useState(false);
  const [name, setName] = useState('');

  const loadItems = useCallback(async () => {
    setLoading(true);
    try {
      const data = await fetchItems();
      setItems(data || []);
    } catch (error) {
      message.error('加载失败');
    } finally {
      setLoading(false);
    }
  }, []);

  const handleCreate = async () => {
    const trimmed = name.trim();
    if (!trimmed) {
      message.warning('请输入名称');
      return;
    }
    setSubmitting(true);
    try {
      await createItem({ name: trimmed });
      setName('');
      message.success('创建成功');
      await loadItems();
    } catch (error) {
      message.error('提交失败');
    } finally {
      setSubmitting(false);
    }
  };

  useEffect(() => {
    loadItems();
  }, [loadItems]);

  return (
    <PageContainer>
      <Card style={{ marginBottom: 16 }}>
        <Space.Compact style={{ width: '100%' }}>
          <Input
            value={name}
            placeholder="请输入名称"
            maxLength={200}
            onChange={(event) => setName(event.target.value)}
          />
          <Button type="primary" loading={submitting} onClick={handleCreate}>
            添加
          </Button>
        </Space.Compact>
      </Card>
      <Card>
        <List
          loading={loading}
          dataSource={items}
          locale={{ emptyText: '暂无数据' }}
          renderItem={(item) => (
            <List.Item>
              <Space direction="vertical" size={0}>
                <Typography.Text strong>{item.name}</Typography.Text>
                <Typography.Text type="secondary">ID: {item.id}</Typography.Text>
                <Typography.Text type="secondary">{item.created_at}</Typography.Text>
              </Space>
            </List.Item>
          )}
        />
      </Card>
    </PageContainer>
  );
};

export default ItemsPage;
