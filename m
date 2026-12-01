Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796148092;
	b=V9c3D6N1IGjfBPd+7FW3DkJGBksfBvOPE1sZCqbInc8ZVUQORwby3saiBo3OxU/GZl33
	 EuhSI0FNvn5Ry+W0EG0IDq+zC5XutnhPQuP+KjaRIMudm3h29feXSneP75aSB3WQyeRKw
	 mq+xqZdQvLFzzKt8vh7BCb8w1t2uT6+QtskP6DkiBs+ZSD1bWNwXY7EC9yUevIvRxRFBt
	 AX7wsJuZO1uBm4asqNaNEufiZO12RpyYcFszCl768dVrlajGkDqXQxyr+Sk4jggiVaFVO
	 zIllddJ26hZJaHOXPcNhYlewvVgdBwaGyjTcWMbWgcz9l8fjLnwX9k59YIM84bdeN7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148092;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=p3+mqoshNhgmeMcK+S10lIdhgB+1Y8Re7aT2zOKGX20=;
	b=Cubgte9MgGGMD8lXGPrdxK0q0ZNnqeTv9ye+pkkeKB2iCnN2nD7z5BMPIkPnIsDBH8OR
	 /ZjHI52crGqAX2AQyD01y3/wShkZqZcrFjA+SsqJT8oW2U5AYlGB7uZ1RrJeOwexLxX9Y
	 VpTIHhvVR1nn78HVbZg0coOnzjwso00k8b9fIjEOhUWdx6zuLGLd9Orra3ATW2ts2aXWW
	 TELeyOkWo+2QBGJ0eSnBIZI0Z+HU7MWvNddKRHtiEx0ZTkCQMFTG3r6jiaIzYnVWjfcKe
	 ek9ItUWk07YgMI7Pg1pKv80P93hCHEw8X6Khp7zDjjPIHv8NLNu4Cbben9dEjNxGYCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Q36olJCe;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=OaB8RPjC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
Received: from esa1.hgst.iphmx.com (esa1.hgst.iphmx.com [68.232.141.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F4B606A320
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 18:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F4B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Q36olJCe;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=OaB8RPjC
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796148091; x=1827684091;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ZFk3nEPkCg2KJTSK773wVZqUvpet/80URmbgZXd/RXY=;
  b=Q36olJCeu6rC9zPfWqbSUkwWcFW/c7HG07bhKB2xhotgw6bcnOv4rWgJ
   K0rezFfOOVW6MqKq+9jvWF33ibFJA7r/z/fG/R96a0U0OmK+9gnv6pI3l
   dQ8rl/wGYgSXR70H5r7l6ylUyRjVDkbhJyk1gdZcP5CJqlh5l+LjD7Gzx
   K3U7LPUZwpfy+sz1nTohNDyGryYBMsgVjGJhoDD5zDW/oVuT9nNiClwBS
   YjhaEeyy19J2a54mlss4VH0GT6dMKK69aCv7kK/qCaZvd5aM29reDja4u
   IKLXEl0gdECPaClg+Synzqot+RYsQBbVqQNykcSNBKvRwc8twcgMQubDg
   g==;
X-CSE-ConnectionGUID: bwZG3ov8Sg2HKea15trsbA==
X-CSE-MsgGUID: g/9NTHg3QWuNUF4G0LEzLw==
X-IronPort-AV: E=Sophos;i="6.27,245,1786982400"; 
   d="scan'208";a="162155749"
Received: from mail-northcentralusazon11010028.outbound.protection.outlook.com (HELO CH1PR05CU001.outbound.protection.outlook.com) ([52.101.193.28])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 02:01:29 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K16VaDeUGcyufG2cOaP9K9Phl19pV5mN4+jAJTUrokKt+EYuZw1mTFJI/5cUkLiBTMDrP0P20yyoEtewmipPjHWwk9DyCBu4kL7KZac/bWwp/ct3YpNoftR8fqUZKyTaEnTOMe40H0Wicc1TD6b0hPjiBkJTEbBwX0GtSG+hhK4FWTBFOehbN6nTkmy85kBthFsGrhEKBpgrRciLAtS0VgJwlkQG1zHeOev9Q/Tr3CfncFyY9lDtTT0XLL+zcVDnbloYO+4kPQ0aPoA/t/gKSI1wdeUjN8x270fOjNsO+/6F5gR8d7ybn2T33dFRAG2YZk3BSKqWZRcdC2o4wfQPww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p3+mqoshNhgmeMcK+S10lIdhgB+1Y8Re7aT2zOKGX20=;
 b=Sj7IdqyanqHm/KklpNSBxXOH/i71coDyyT4SqVdNlW2Hof37O2yTWj4lFa/1AEfbbGV5YqOrjA+6gDjD/9qM/wc3sPlpwvOLy6BAZ4LP/X1FhmMWCoaAvZy/YZOaZyCYUTtcr9xXmu3MfqDGovcBqUJP4mqYb4SgItj4s9iZkohv2WeQWjOQePvfWu0rYzc1gQzeJAfDwQNeodMhHGbMs+WJZUOujZW0HeAdSF8rUbCfGabYbFtKPuwvKwBWzn2mAPrjiFEY4Ttp6JWsRFLd7JmAE38kpaWARbG2v7wMT1Wvte3C+NYl75NHz/sk2l1jG7jZrC1n4zpC6PCRDk+55A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p3+mqoshNhgmeMcK+S10lIdhgB+1Y8Re7aT2zOKGX20=;
 b=OaB8RPjC+yrvfnqHmwrZuwS6U07K3JkDpx4/P6AFKajjNqLMktYxa2MJPjWpRZqseRiGRkX8eSJeERQU7c1XpCQS2vy/LRLdGfkK3NR03OmfyYzVG5SQ5RHZoqWshuJOGJUn70KF+UQ9gBosDOwjYWpWIr8WaAVClQYbyGZ+LVA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by BN8PR04MB6467.namprd04.prod.outlook.com (2603:10b6:408:de::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 18:01:26 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 18:01:26 +0000
Message-ID: <0f1a36b6-a43d-49ea-9d6a-572ca70355f9@wdc.com>
Date: Tue, 1 Dec 2026 19:01:20 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/5] btrfs: zoned: save last allocation as placement
 hint
To: dsterba@suse.cz
Cc: linux-btrfs@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>,
 Naohiro Aota <naohiro.aota@wdc.com>, Boris Burkov <boris@bur.io>,
 Filipe Manana <fdmanana@suse.com>, David Sterba <dsterba@suse.com>,
 Josef Bacik <josef@toxicpanda.com>, Christoph Hellwig <hch@lst.de>,
 Hans Holmberg <Hans.Holmberg@wdc.com>,
 Wilfred Mallawa <wilfred.opensource@gmail.com>, Qu Wenruo <wqu@suse.com>
References: <20261127150601.803290-1-johannes.thumshirn@wdc.com>
 <20261127150601.803290-3-johannes.thumshirn@wdc.com>
 <20261201160726.GA19892@twin.jikos.cz>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <20261201160726.GA19892@twin.jikos.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0389.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f7::7) To SA6PR04MB9447.namprd04.prod.outlook.com
 (2603:10b6:806:436::21)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|BN8PR04MB6467:EE_
X-MS-Office365-Filtering-Correlation-Id: c4ac0d73-517f-4de9-2915-08df4fd51dfe
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|19092799006|23010399003|366016|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261021123027099003|11063799006|4143699003|18002099003;
X-Microsoft-Antispam-Message-Info:
 AWN/2Uzo6kmkoRS35YFt0kqZ+rE02hSsqSLt8HthapF01uiVDzxLuKKfiI/8JQGGjluG1gk8zvljh9/fWd9vhRRIMqbfNV/SZezr7J+4GHkEXIfNVRdLWIrVgGUMunLIgKP0/nQQqJHEeXpz85Do4WYlKZOOiPrS5NaSJXP1r+CBCbfe5rL3F5F5sMC0hnr6sFqqIT1thbp5251s0mpReHI4XFWrBxBxF4UFJgahOYnrfFEeJ+EKMOqbCnJJ1xSZ5F5aszftuXoQDSM42BhtyQxcFLksCNkmhxOGTuObRo9a6eyrikzLUDHS/SZOHjh9RWqsG3K9iJ3y2pss/4/+haOAzTSuxheZDIHlGbRGPL4gyXtiy/YfPSvzjNIv1fB7HKyYdFfTz4oj9ZvAmr/WAkOtRbuKDY87fwGmDtkAl8LOGJUkI+Zs2S1b980siwuAbpYclnEjcJQD0sxxrC2yrdNDDk9Fvqg4eRskuCKkVf0Kr4DJEsgLx3TeOiWHXKwt3kBHBAJbQzEh6Urgm8Ith8PDMAZHoSb3uODB1rIUyNBRDwcT4G1f3++v6+3AeRjp5CKgs6mPwwDJea2c65ThEMFCFhpJYDViMWHUbYCH6rE33BD7o7FAqcxi3MLBOiwj7ENrmEi+LMgIJPDUHPgZ1WGXzyBVB0nvX4SjfuM4r8k=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(19092799006)(23010399003)(366016)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261021123027099003)(11063799006)(4143699003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?N0hKODcvNW0zbSthbUNnejdZYkVZL1AvUGtzUU9yeUliTkZOTitQUzlYeXB1?=
 =?utf-8?B?ZHBEWlhBQmxGdVdSeEZCVFJDVi9vSVB5MXJlT3VWNmE0cTlDYXpSd1NJQWlG?=
 =?utf-8?B?Sm5MQzB0Q1FkMVc1YTcrdlVrRzdxa2ZsRWNFdERmZFpZUitYbnFkeUk5V3VU?=
 =?utf-8?B?SnlIQ1d0T3dmeW9SUitDS1QrUEN6ekZjTkVPQ01vMGxaenp4d1BRa2JWTVZ3?=
 =?utf-8?B?R0ltbjhybU5DQUhLeG9vVHhmNWY0WG1UZktTTXg5THBQYnFYNWZRTHRUV0lF?=
 =?utf-8?B?OVVmQ1RuRXlxdUJVdklrQnp6RFJRKzl0TU15azNteXdaM0o5SWxyWnN2dzRu?=
 =?utf-8?B?VEV3N0YyZUF3Q1BmTkFKV3RqNWtJYk1sVW5xS2NOeE50RUdTZ1QyVldNZnRO?=
 =?utf-8?B?cU9ZYVJ5QXZ5ai9HYjU1azBXcHRJRFVxaGR5aGYyWEZjR3U1YmpjUWNaTDFO?=
 =?utf-8?B?SkhPTzA1RWZJNTRETkV1anpqcFhyU0dUVHhsTGtkM293Y2tEQkx1V1Rjb1p3?=
 =?utf-8?B?RW44UUZ0MGRxTmhYZHU5UEorTm0yV2JUY3MveWRscDdKY0dDTlZkOFk1SHA0?=
 =?utf-8?B?U3d0T0Rwclh5dHNsTUM1SUlNaGpRbVJLdHpmank2RUh1TkUyUnNDYnhJOTMx?=
 =?utf-8?B?czk5R1BVcVkzVkRidVZhclhmWERMdHdJYVFDbVhYYVJNWGJtSU1GOWt3d0NX?=
 =?utf-8?B?Y29Ed1A2QkZBQWZubFlVRENzSzJaK0l5bzNGalhkazB4aGxqS3M5Y3N2U0gr?=
 =?utf-8?B?UWUzSlV1eWNTSS94dlI1emdxUzA1VndjbHN1cnpxSjhqWkhVZzI0VENNRmY5?=
 =?utf-8?B?NHREczd4MzBmWmxRVjNEbEYzNW9ZMXBOK3hFcUd1RTQ4UWlLZHpraHc1Y0gx?=
 =?utf-8?B?cU4xSnE2dFZJV2JKRWZueVV0Y3krd0VMajNiSDlWQm5RZU9mcHl6S3lTY1h0?=
 =?utf-8?B?aEhLd0t1bGNQK2ZCWDk2eHUrY0dLSStaZ0txNVhnS09PQ0RSazZBRWgrZENw?=
 =?utf-8?B?bDVyTHllalQxa1VHci9GaS9GY1M4QlJ0V3pFNENWQWEyRHEyVWN0ZEd3N3VV?=
 =?utf-8?B?dytqTHdKM3ZlZ3Z3bTFnbFVQZ0JBZklXM0FnL2RxdTU1VUtndnRlcklHcmk0?=
 =?utf-8?B?MFkyRWZMSWc1V1JWZ0FSSnRyejJHUXQzQkFLSXhhT0xRdkNyRTl6SkN4TDV0?=
 =?utf-8?B?bG1uWUNhalZGVjYySDFud2lIbjk5ZTBiMEZkMFlwUkRNeXdsYXNNR3lnOE1S?=
 =?utf-8?B?QkRBNjhMWE5JK29iTUhlV0V3eTlLclFwMnVtcUI3K05yY3R0b1cvcm5ZVUdH?=
 =?utf-8?B?TlFPUFpURkljRjVmTUV2RXJPYmVDQURwSEpRaFladzNJTWpSa2czdkFEdkZJ?=
 =?utf-8?B?R1NjWHNqQWNGUitjMVZCMzJPWE5iRUZKR2hwZUx3dURwbEZEQjdkOEhJWCtt?=
 =?utf-8?B?RW00b2M3aWhicTdONkV3VTJaOFdvbFhmc3ZBSDk4YUppSjVQbVRRM3B3ZU9h?=
 =?utf-8?B?MUp4QUJuZjJPa2lSelVCL2RWNzZxaGRFajRvSGkrREJFczJFVHpOc2xnVzly?=
 =?utf-8?B?NzFoU3oybld2NXk3UjY5SXgxcnpkKytXbUx4TDBrM0h5dmoxcFZJM1p4MDZT?=
 =?utf-8?B?NktyYU1SWU5IU3ZsTFgwMmFPaDZ0b1k4cVVHZkNyQ2lmNGp4ZndDaHJYSEcx?=
 =?utf-8?B?cFJhems3bkNtMVZRVmxtQ2l0VzRYY3hRU09FVTZQeWFDTmNSYWFJUzRGNUQ4?=
 =?utf-8?B?Wm5WSU1KTWxTaytTTjdPTEhyeHQyVEdoUTBWUm9ja1J0MHhRQllsVytYZzdr?=
 =?utf-8?B?R1JoYUswOWhYcE1VbU1mdWt1QXFPNnUwOTVpcUZKZ3NLMWNGeitwL1BaWEVn?=
 =?utf-8?B?L3ZYNU9JOEJWWGFRbHRQV1pRQ1ZyRm5nY21SeFZLeGFjRjNZaHVBaEtaQXYx?=
 =?utf-8?B?QjFSSnZDc0ZiK1V6Tk43SnhkckxuYzBhbGpaNFNIM1BjaHl0MmVvQVBmeGtj?=
 =?utf-8?B?L0g0RDJ2azdxb3JWVUZtMHBPQ3J0VjF6ZUg3eUQzdDZhbmgvcUtTbzlCMFg1?=
 =?utf-8?B?dWEvZkpRejZDUlhVWTMrRlF1M21Rd09yUFJZMncyQnZEVE93bTZ3QTVVdHM4?=
 =?utf-8?B?WUlHeFlhRS95cElac1NVRzNQcWFWd3JWUFBra093RmRuLzQwUjBYWjFSWFMx?=
 =?utf-8?B?VFhEQVFJSlcvQkRKaVM5a1k3RGFhRXVPaEhYVjVOMnF1Ynl5ZXlIb3RQTHJi?=
 =?utf-8?B?OWh3RHBSQ292eS9kVXRyNnFIcENMelpYTVZ4V2FjWlU3MHkvTnp4Y1BEYlMy?=
 =?utf-8?B?Q2s1ZmJIclExRGYxWExKUEFqbXg0TEd0M0FiR2d0MkpIRHNsbDJjYkovMHJO?=
 =?utf-8?Q?EKIXfgpOjf7HvahI=3D?=
X-Exchange-RoutingPolicyChecked:
	gq+t8JxcIYmK4Pt6opBG5dVg8rfbC7TrNl2ATs2tAxlbGRryn5Vgpg8B6+wIZoxC5dEfTshxf4R0KI0C5BDAFmqOt0ZhQ9cuaE3yNZrh1jZ+rIlZKNXoIi1+Zr8jVPbiWsjA2VnX8ijHSh8zbKylCiDJTg2yygo1G0qsWgSDib02Id3+1CqQtoB08DY34G6exIth2vdwNwEaFhZSOdKnlT7Q/cA/zJ3MfE/bldleo0CmcH0nU6GaI9tQ5/WQc2Is9a9VOwLtWbH2JXeAmVlR0/+R80MvOWZR6cN2pTPzlQgW2Zrj4ThNRgeq5ibf8xZYPX8NkcmUajSeDiyKzfIQyA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	xcoXz/qXC4+W4NAV14JPlHK1PmzHI7j/KT3AaUKmHNF1ZoeXBAoOKGFpowhmgQvEvBygzBxAyODavHrTfwBULeZ6QQ2KrrYlUxsX5MKHG1HSUjcYLS8vOGYeP4BoO8VDZrV63D2esaDR9N7du3NAdtp4gYRX3zy6d43cn7hihPxBZtMWzsO8Wm0eH5mMhR9CF11GV79S/RtCNYgxg+FwGoLXIU8nlxivhDzSs6fCy72N3/gmYtWjICucUTAbJNK8sdtx0khzuULpmqDKOlbYsFxCmcniqMEKP+43fI2uHYTzW5qyIuBphpepuBvwz7iPB9aUFpwIS0mDCuaa3HXfCQ09acJxJqww7omV+EUK2heUuS8pYUqP9YSsndlaZxw00Ky9ffFAJv24SrIK3DNMzxWsmiklCzIfmIZPpJfeBPZ3xOghCHv8mKoR6DURayFMyN+Av9gHMseAcr1+k/hMWeaSYW3PPGE2N3M/mX/aQBcFA6bkWgCHzXSdx45GH7mDptWTO7r0eWcizbuA7wZRag7AoW95qFV6WkQzvFhQ5t2opxgC4cVyv+x/2s8h3qnMGraslRs7uYVU42QtG0WyPVRepPwZot6Ki1QydOCRpio0Hi6CbYwFDgma16COdYs1
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4ac0d73-517f-4de9-2915-08df4fd51dfe
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:01:26.1271
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z/oD/BGsEnMxYUdHgCKfs85Kw1mrsDf9h0yue002nxgdA/x2Jn5+SBWoRu0NDMC146+ullh+caobk4TC6MKvBPlNafzZCa0xTyT9qr+kb78=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR04MB6467

On 01.12.26 17:07, David Sterba wrote:
> On Fri, Nov 27, 2026 at 04:05:58PM +0100, Johannes Thumshirn wrote:
>> Save the last allocation of a data extent in the inode and if set use it
>> as a placement hint for a subsequent extent allocation in the extent
>> allocator.
>>
>> Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
>> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
>> ---
>>   fs/btrfs/btrfs_inode.h  | 2 ++
>>   fs/btrfs/inode.c        | 5 +++++
>>   fs/btrfs/ordered-data.c | 7 +++++--
>>   3 files changed, 12 insertions(+), 2 deletions(-)
>>
>> diff --git a/fs/btrfs/btrfs_inode.h b/fs/btrfs/btrfs_inode.h
>> index ec1b57d95af4..c9893a1e433b 100644
>> --- a/fs/btrfs/btrfs_inode.h
>> +++ b/fs/btrfs/btrfs_inode.h
>> @@ -342,6 +342,8 @@ struct btrfs_inode {
>>   	struct rw_semaphore i_mmap_lock;
>>   
>>   	struct inode vfs_inode;
>> +
>> +	u64 last_alloc;
> 
> This increases size of inode, is wrongly placed after the embedded VFS
> inode.  Have you checked if the size grows? It seems to be used only in
> zoned mode, so it could be behind an ifdef or potentially merged with
> another inode item.
> 

In both debug and non-debug it sits on its own cacheline. If I move it 
it will make things worse. I can ifdef of cause, but I doubt cacheline 
accesses make a difference here.

> If this is meant only for zoned mode the name could reflect it too.

At the moment it is only used in zoned mode, but it isn't necessary a 
zoned only thing and can easily be lifted.
