Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796645957;
	b=rCOgto0XTELnf+6qyI1A2qkY/VQiGo/KK96hVGKYOnqKKJBRngoBw8ShFoyo787W3EJJ
	 NvvjgeuNLZN0goDuy0119QCVonRzqS5RepjvkuttaT5obeM9TdHgX0sX/SkFn0g1trgiY
	 mDWLJMiwu9aB6J8b4c0R4pPj4stEfLdt/3z/eIR+y61x4Tsj+AbW2JIDOL/8pbP9Nxnx/
	 mPFa4Di2dxSURMC59wnXD7wb5w4r3Vz2kYOqU+kfUUXwavtYhUByxCveqqxS6ocMECE1V
	 PxOl1Q9hD/N/Y6OvTcXYLj6AiEvF0Jang/sunhhlW8wIILmgKvSY3tNGrNn0kAQGokA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645957;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Zvj172Mnbn3CNnnNaebZrrwkpjlDy9oH+H+Wq9CLfz8=;
	b=ciOCm7GjCe/w/eJT4JnmG/E2R9WQRb/WrseHyNFQgfDZeYbEqQnmldLWuTjmhAY0nq6T
	 YTQ4hK3cpj2ya3mJ6r0jt5ZpFCH0n0A4DYAThKfOGZKAGfrZ1FBpaEv2LQ0j6jCyEL/gr
	 qC87N89ejS/1fKGymSAs04OlOXCAnkDlp3lwT2aB2s7jdjABfYD3Ta1G/j6uMX7jvLCNo
	 rQ25lQyZn/UajsMiIuBCA7YGSRj7nTBlICA6iz9SDSpWrOi7DcTvz74SU6Wv+ui2+ibDP
	 403rZHFzr3tf2dlGbtZorFpaXJuWhZtoHAFUixUy0v8+0pV1+au0B+JJQ02ES0E+DFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=WzPINlXT;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=xDvMpOnY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19AD0606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 12:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19AD0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=WzPINlXT;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=xDvMpOnY
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796645966; x=1828181966;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=+N5DVu4JXIDn0D8BNs3XAVN7U95nzLE/Dr5v6D8oNrE=;
  b=WzPINlXTWZmeqPQZrUcZZAQAbYqewZ3A2P3Q3AgcgFIpr8UUVefxLKTl
   dOLw3Os+NXCoHIxaK+tHu0FXpfUgoP/8BXIfVOlh2wfJPmCiCZiEidKEh
   NRa6vuAVMs2jrIntlMFSsJtAlUUtNhsclelSCwqDHeF0UUiBb8GlPqSoi
   paAzgxZXnuImIDonchGZ8ApCAPEuhrJ2Ux7Jtxygy2fZ/z48XHEn1Gf1m
   JzUjoPGtf9LpLDgJxfFPHsLEgEdRSUfGiq3Gd1wpeh1J2xn+wFhRIvgqr
   9pNkv+EuZEDNzkLBPIFxxcg3uVgKYEi1nazj8UidTgX2aKz6Bm0BBjwtx
   Q==;
X-CSE-ConnectionGUID: mMUpG4GYTS+73/DCoaVP8A==
X-CSE-MsgGUID: CyUfZZiKQSWnTJ1Ml2LQRg==
X-IronPort-AV: E=Sophos;i="6.29,83,1794844800"; 
   d="scan'208";a="162672836"
Received: from mail-westusazon11010012.outbound.protection.outlook.com (HELO BYAPR05CU005.outbound.protection.outlook.com) ([52.101.85.12])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 20:19:25 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F4+rrKcVo27zI4uGHBxwMyuHqo2W7NvdQ3w41QSMhG13fQa7hZxAyjLsfn0FgySXho7rVof2rO79FR8wIxmCPYLVnP8tokrhP8b3YvkIftsnNGgoZa4mLIB5U6Lax/Jja8g/CbES6SlSp7y+6IxhzYVr6mB2BO4MbUGfG3qgIHHS50JLErYjFpON2y7jg3l3OzGrjZ4RUeCjRQXJYaJ6XO7AwSVYkMht0esdcBZ5AFeghDWhi6Rg8NFU/BxcKum0SFxalktk05I6kYutc6wjjIApdbUNo5SdR6a8RMDqr1gq4NbmWpaElAxomEPILGFNYyuPGi1Ilt5HIsvNWC2GiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zvj172Mnbn3CNnnNaebZrrwkpjlDy9oH+H+Wq9CLfz8=;
 b=nOwq/ZYhPw8f/uTi1Ua2jjawiDQcCKpBjZpn7JzKb4lTme8fTln3pAF3qdQcZorFImiWHJr/RMMRsGxWgOApGAf+mLKRTKMd8B7TD74DHM6cNyF3eXGv5RRi5l6SU5XuCMZf65tVwcZ+ULo19BjzKJIKJw7g26ovbj9GbjPzZkqsyszIZEXpOTGkV5O+enhXsV+oLdgnMsYG9QypB3m+CzVtHB680ZkjUZezZI0fAdfZxaT1rSFjZaqLy/mff8MRFj1ZaB0VT4wwHdPrktC0vk9tTPD/QhafD508xwzZdRqgCckk85tqEmrM1cIVQqh33XSD8i7ePsLvRTSbyj8LVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zvj172Mnbn3CNnnNaebZrrwkpjlDy9oH+H+Wq9CLfz8=;
 b=xDvMpOnY0UVyjKksjwd8nTfEr9VAkTQGvS+E9WBqQd286EPvUJ8ENqTYt2JHcZ/nGHq+st3gVCVit10fLIguFas2ZfSehNdDCmgjAyKPl5gI4eX8SLJAfAZgQuuoDDeGYnJR6kptQh6gAC6XxPb6EuKXprIbFQ1f9ZBiSUoMlUc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DM8PR04MB8088.namprd04.prod.outlook.com (2603:10b6:8::21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 12:19:14 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:19:14 +0000
Message-ID: <6ffcd557-0cf6-4a1c-995d-81c8718f1b9e@wdc.com>
Date: Mon, 7 Dec 2026 13:19:10 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] btrfs: zoned: serialize zone finishing per block
 group
To: Dongjiang Zhu <zhudongjiang@fygo.io>, linux-btrfs@vger.kernel.org
Cc: naohiro.aota@wdc.com, a2jphilipp@gmail.com
References: <cover.1796287795.git.zhudongjiang@fygo.io>
 <356b8fc26f97db9b175108b60c3a9d6e60cbb070.1796287795.git.zhudongjiang@fygo.io>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <356b8fc26f97db9b175108b60c3a9d6e60cbb070.1796287795.git.zhudongjiang@fygo.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0147.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:98::12) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|DM8PR04MB8088:EE_
X-MS-Office365-Filtering-Correlation-Id: 68cec89d-47f6-464e-96da-08df545c4eca
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|19092799006|376014|18002099003|22082099003|10067099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	BLKK8SzACz4QQuUlBfN0updNTvrZ4ODP3t3vGqBwayF4Q0nw7SPD1raW9APqLU8pvMHZUlBeeFJwsYh4+7cJlsp9KSX7hJC/OLZP4hHdXPWuhFfVjD1j+jyuutmJWluAMWEX49OMGVtjRiSZKMFqAx4r900ihYio6A3QQV4NsBjbK4/WTDfloZ5cpATrerTqRK1izUVW1tbBQXerchL29Qho/rGTmGBcrRKxWbIGWSBl8UNbooJkaMxo19DEFrmCXauJ3YlvVq9WVilyY/8UvwM8qBUYYjsANZLCKcKjewvv7rlpu39AxUKZwU7geKYcloWrvnK67n/rZf8A9gI1VHKv+lYMheEnRm2DWLVvBERfuMmkIbE2p8wktgTldYr2CNG+RQgok2vnPoPDi5HyPehEX8cvw1BvR1gNM4jtMi3JtdVEzq9xOK4dkSFWL1Dizj1sVCK+21OB8CAR2KbHY0zB79csN5NiYASNKfBFWIQm8bd/uvd9tp8K8LEsuD0ETWkNth3PW9NNpLs+IyrA+FPfXWqh/uFx48WBjIQsrViLTpve61LkhPFNAiKJYzqCYUpNLqxVr613UqJIRp9EAx0LidRS7zkux22qhT/t2R2/iqhhGV4ID5VN1acsfEM6hsELMYpsLNfpli08u0q0qWd2B+cb5H97QYneVlhii2E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(19092799006)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VjdiNVYycU9TNnBYbXFicTJoemZxS2RoUllrbDhSaTl3NjEzVDlreWsxVURW?=
 =?utf-8?B?bUtoM0tEVDFqZTNtdDlpT1l1SVBKMXQ1UFZrdkFqYVhyUm1XSU9JREViK1lh?=
 =?utf-8?B?YlZuclc2bVRPQlFNMEVITVJvdGdkWFBnSGMrMmgvdmVvYk9RTmtERGc4Qi9N?=
 =?utf-8?B?ZDdvZzZjaHRDYUxpWmlZYS9Gaktla0ZwS1l1STREdUhKMnc2amtzK1hxODdj?=
 =?utf-8?B?RXJEQXprYlVXV250V1hvNEFNMDIvN0gwVkgvVWM4SnI0ZDl1VmxLcHNCK2gx?=
 =?utf-8?B?T2hlbmpUS3FVcFNXRGhrUy9YTnJiSG9tUkZsenVDWEl6WWd2OUE4bWhPYzNl?=
 =?utf-8?B?ZDVDK1pZYy9pK2U5UW4xWm55YldhbERJRk5GOHBzNWMzMDVlYXZWYTNrK1Vs?=
 =?utf-8?B?YW9aWFplTjE2d0wxSFRBVVB5bkg5M2ZMSVE3Y2Z2T21BdWRHZ3JKVDRiVXUv?=
 =?utf-8?B?ZStpODRKTjFEWXJGOWFCejVQMDh4NWczZzFVRHNGa3RJVFBYRG9lNmR5aU1Y?=
 =?utf-8?B?c3h6VGFCcXBiV3B2b29SZkZWeVJOUUgySlZQYUJ3ZnV3T0hYS25tSnJlNjdr?=
 =?utf-8?B?NkNFWDhuMFhZaCtjU2ZDUjlZVE54KzFkeU9EYWI5QUZzTXRrcVkyUjR0dnda?=
 =?utf-8?B?M1lRNllweFUyVmM3a1ZyYXhGYndOaVhjRmJ5anVHVkd5Q29EUEVUOVVEQkdy?=
 =?utf-8?B?QTZtVkdTZm1odE9IM2E4MTMxYzFDVEp2YUNLQUl1S2FrTUd5OWFieGJmUHVm?=
 =?utf-8?B?UEZtL09COGQ0cXJWdDdRSjNINTRpREgrTkgxaE5FQ2RPZEJFMzhMWHh6ZlBL?=
 =?utf-8?B?ZVNkbzM2dWhRc3pER0hFNjEwbm44TnRxM2lqT1JWMlNMeGVZQW9VSEhaa2lM?=
 =?utf-8?B?SVdIdTYvWjNlc1BGbjBBWEhlenNKL29qSVBBMU5abEJ2dVFEOGRpYlFnSWJn?=
 =?utf-8?B?MmtkYjc1ckRYTzJ4d1RDU0NwR0xjMFV0azBzVk1qSHE2emttZlJINEwvakhz?=
 =?utf-8?B?WHdhOHVIYXRnclhNaHplUkdoTDN3ZzB4RkFQZFRJNFR0TVN2ZWFuaDBJcGk4?=
 =?utf-8?B?aGFxSVMzejhwNjNVTDlNNlk5YjRmLzlXcTlKVk4wRHBSdzdld2FFZ25hQ2dv?=
 =?utf-8?B?VXBNTGtsbTZsNHN0OVJWU3ZPWmtpalJEU24zWTN4QWZTbElOMmVXN2pYQWVw?=
 =?utf-8?B?MWt3Y0QrdVZDVGFtMEtmZzVTcDBpYy81TDdRTG1VQlhFbDZRUFQrSzc2cFdL?=
 =?utf-8?B?cWhjVUVFcGQreWhsNGlFVjB4Zi80em1kNTRhN0tHRHlHYXpTYk1tMmhzSUQ1?=
 =?utf-8?B?U0g3YmRNaUZQcG1mck1DZjhNQTRVN0FCRmE5bC9BSVBkM1cwLy9kQWdHQXBO?=
 =?utf-8?B?cUhNY1BGdzIyN21Od01mVFBiNFlyUDRjWVVDeDcyVE1qRTc0OWRBcVlaN041?=
 =?utf-8?B?bWtLUi9DVXEyM2ZaeFVBcGFUelZGTi91eU9NWXljT1I1L05zMkFOZ0d0RlJv?=
 =?utf-8?B?SkVybXV6dTVIaGdHSk91R1NOREM2VGdDa2xQUWUwd2s5YnJWY21iQlFJZ2o1?=
 =?utf-8?B?N3VJRDBFWkE3K1hTaU1tMVpGSVNsSnY0QUNiVXZFTzJDK0xkNEdZelkyTU9N?=
 =?utf-8?B?V2puMC9mVllOcGN2b0pObkpYVzJhOTE3NVdHLy9mMUtjcFZLNWdBUm8zVXFy?=
 =?utf-8?B?eXpLOU12cmZEaGppcXkzcWRZRmliZEMwaTQ2ZUp0Sncxd2M4c0xFNXVzOTFK?=
 =?utf-8?B?VDV1aytjcFVDdVNNdnYzUUtUL2srSXJOWURzL1hwVFJtWkxVenRwRmZUTlRO?=
 =?utf-8?B?Z29SdG9hUXhJL1RXYU9Xc2tUUlJldXNjTDRkUDk0NlJvNHBaRU05SHJ2d0Zs?=
 =?utf-8?B?bUFFdFJxZkptSFdRNDNUSDk4VmRMekZuanFrRE1VS3gvcjRyVnZhS092c2Iz?=
 =?utf-8?B?bmhpQmpBUkpMYzg4bjlrK1dHUlBsNnJzdTJ0QStEUHNxY0FSRC9uSThCRXVR?=
 =?utf-8?B?eHNQTkJaQkw2WDRUNmJBajJWcjROcW1ocDlvVzFVOVR3Z0lkaGRMU2lnL0sw?=
 =?utf-8?B?R1hacnpiMCtZZ0lDaUlLY3dreGJpL1NLNmJ5ZjRVaWxwa2tDR0dsakNGUHJR?=
 =?utf-8?B?RjE3R1lxR2V5cFFsZkpOUzVQdm94dGRoSmZtL2tvaVFHQlZ0SC9DR29YVXNZ?=
 =?utf-8?B?alIwTm53OW9jYndXSTJ4WHFMTGJ1NEduWlpBWXJBN2VSczBtKzNTbys5ZHU5?=
 =?utf-8?B?ZWVrSjY5YXhlbVZBN1JCbnNESHEzRWhoUUY5c3QyYy9aVHdjd1djbnA4c1FP?=
 =?utf-8?B?QU5YclZLbW1TVDh0SmRFajdZd3BYT3FQZ2xyRU5rUWpueXY2MThjaFV3U0ZF?=
 =?utf-8?Q?VE2BGWhwsMpl7pGzNPvEX75u+rK+hs2iyYA76EewciQFg?=
X-MS-Exchange-AntiSpam-MessageData-1: 9DtyZzta2dQz7ZuAI5+88CK6PwSmfUlxm4g=
X-Exchange-RoutingPolicyChecked:
	mWXtbyNv3WdekDM2fanoMen3/N0i7pzagRJKpeahBOFATtko+anG9brV6WzE6xLD0mtZ5mjvd/BvkqRYD/X6ZFk80IT/oMUs8rnE9oMa9m1X6FjYX1Ig5QFmtHDoC3nK29feJdTW/EXiGJiwN7rtpceVkwzjz9iWvCJXd/ly3Nssgnszk7ELKabLQu2w/73UfTv73snLo/DiBP7JZ5RprK4IyZ91WqfxgE3EK+uGWjZ47U5PlxcAKA/3xOoPzDKOBFT9mn2vr5bEG5Le+e3mML2TsykQ4u1OCfbQ4svmBNk5dSERJZjAl3VCDGFDwZdIP8A+1HUSNF2ympvZ7u2WYA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	w0QygJ6EkrRovJudhioTN0aKalTllzOFTqUyBXK/Wmu9OU17tIRI7Oqy/ZzS0rGzH4DmNVkJ3CCNbD9EvkANbfvnBdUad7q9/Xuikoc8Uoo+9qRc/sqVLpjSFJypWrINfC3bk2vbt9XYQBfvp8AjGCr/fA5A49kMbY7Tr039g/vRXYlORNylr3GE2bGCkJM9bxDfSZBoo9Y0E1FmnX0Sq9GVKEmlji2BkaSzViof8MO7qqFdfbYy7+Bw4CoeAZQh2oUDXxHU9FxyvUv0rriSP94aK/TnLpI7mcXBMfmXfGZjlCZHPm9pGV8blMCTdP1C8bpUuYGLwMisYvI2KOZMc7lEKK77a+yLaIBSGpZqmyjApLSvxvspVXZQT2lCH4SkGvvr5OAbgByuG61w+lRcTxeDRfOoWbeJzpKE87iP6XZBfJiDAZB93JF2jogyXgRpMIu/4/XjzHlgcsxmYRejiVqQcz2cyM7wQEHRC02uZzpiNP/tyXZLnw3yJE0DDBdPmEvqaNFzqbTkhIc9a1Xz6MUIILs9n3Yw33t0V63FQvpQ1QskONyRi3J/EhGaDx1UFSX3NsTJfNbuQTvkgaMMy7XWt6wPTzeX8CMDCa4eUvQ210JLqXRYrG8jfWcDR9Gr
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 68cec89d-47f6-464e-96da-08df545c4eca
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:19:14.8036
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qHYQhBUj/6pagNKcm94WgnHc5V+sYREOwqkabJTdAvlUGQVQB1G79k/K1wwOTc39xm93jExLgF9z69lje8ywId18mW5jwhUgbo4SHgexS40=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM8PR04MB8088

Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

I'll add Fixes: afba2bc036b0 ("btrfs: zoned: implement active zone 
tracking") when applying the patch to for-next.

Thanks a lot for helping out with zoned.
