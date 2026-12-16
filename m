Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451450;
	b=zw0D5tksDXmy7++/Pv4EGEJ5QEX8AIM7hMVhbVOEKyANDZc9AVFvgFe41cjAt/cfkyow
	 lsbQwd0dgOSzfLj6AHdthGGsPIump8U1NPUAR8S2aPZY4Rt871vnYOR/yv1Hx5GGivKr0
	 mL0MGvEz8d0qk/WAUxGrcf290qpNLjcXA1t8ZrSXbUtB5QGD5OZTJIXbV/o7R3PboPKWb
	 55ptaQFNAtGcqJqwLUUFy/tsCg0lAzg5e78qukNQyIk7UD6FQD/VcLMqS4FcL0yVsRzpt
	 nGE3FCIQsgL9PQHYtunRsERtaWzWP/LWc26uSdlS8TS/TxjyBOD4vI5+U2rJpfwc3QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451450;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=UHKaVyqZEBO/elV2G8kAxlzsuG3FOjHpHx7qYlpyQ8s=;
	b=JSH+x6LcJrtfp4C2KqDZ7ZL9NJDJ7tPnUWlT6QoTlQ2CphNFh80No2n0hkOM4aUrDnev
	 Ax8SiXeawlFPRNzJNtqgsjBcm9Xl3jIF6CjdSOrKit2c6sknaerjK5prFEXouZlrGJfOP
	 dmvItcK3mWThRL+HYQUovpCWukp/3we7nshryM8UsFjJ1ZdhgirDyUi+ygkRL7UigUHuc
	 rxoEnDz8kQMh2FYgfdaQ8sHtKQoWgBwqnDaEs0lLEJnNvQuUt26KD9/Eah5mwUuiZS0SX
	 I3VH40dmuixLLSMBO6z6wOXagM5JAw50lZtK34mTJz9wkaV8zPaZw5zFS99aColbnkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fgrj1VKk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.44
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011044.outbound.protection.outlook.com [40.107.208.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E327606B7FB;
	Wed, 16 Dec 2026 20:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E327606B7FB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fgrj1VKk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JTB6crEaX3SwYJVPT7hncesMJzjBz70b3HbRv5oJedD/0Qu4v6cLMUgbzGPkiWSp30L8wfxls3YbVtS71MzNbwCeFuk45h3qPcCcbhrlS0AmchP1eRjEdtZHUfVd3kwLiCcSMS8YhNh0M7lzpGHfxCbFNCZysgihUnkS9hmTup498nLvgZ4oYonDUb7sRzrnOH2EzCbpcgj9Z+Q7vLcwKkKEr0x71EpTIZU/AK3te7lbF94VMHGDFW9ahK5/Xj0Nur06yS2tmht3BA1fFUkVeWhNie80fPIg9I8zr/pAerY06qrI0QMAFkYu1ULJsR6bQvSXEBKfcrctj4+ll/hbUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UHKaVyqZEBO/elV2G8kAxlzsuG3FOjHpHx7qYlpyQ8s=;
 b=Kl1O/pi5Mru9FdScYZnU4H/eIbwqhBV9q/X5FdUn7HdJ5x8olK2Ck0aAmj4CEXXVztR+BacqeCGGy1fxvlF7FZAIs2y2LqZg/RNNmS8A1jT+sWZd6btu2voiz7GiI23AYrqWutLB2vk0Da5C4hHy3c0EDHFdJLk9c2G/JCOhb9crPfqAybG9v4fXEegB/Tg7xCVr4G0tpya7HcnFhws7zICw7jzq03ea60sdg2cXZRT64StocgK+cY4fiu1Yhlc+d+YgMs8AC0ywYuRQpubFqoYyFWEQFcGkdtwxj4eZ1Y3g/iZRG3uylOCQVGM4UEZgeYudYJuk/w6KoYqAgwBlYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UHKaVyqZEBO/elV2G8kAxlzsuG3FOjHpHx7qYlpyQ8s=;
 b=fgrj1VKkf1D6dXDU2xLx+dgTfpWgvtO/H2HPhPhx8BxqtKFYbp4qCDwld7ApjQizIJrmC+i1g0RCf3h91EKdL7pp+QQa33qVs3uTQB/EoOTsM9gd0I26zUJFE/96mCeHZLQfTpQnjSe7LN7Vfm/qZMcGBU+yS0YQ39ab4UvBYGpx3xGG/qpwzlIL/FodFqdEu0eSrD4s3QFJXYI09Jah3SfcDYH7PMdAQBh/4p8blrjz1sGEgiNbAxJfTt9RM8tpxp+J2+OVCgyfIck52UJ6tkAFlrQ4HDu5NrI2daWYcI05zvJubQNbYb/S9AljGFJI2YYHGUIqs3wzEYaBlNix3w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS7PR12MB5982.namprd12.prod.outlook.com (2603:10b6:8:7d::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 20:03:52 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:52 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:17 -0500
Subject: [PATCH for 7.6 26/26] mm/shmem: shmem_add_to_page_cache() only
 gets rmappable folios
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-26-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Alistair Popple <apopple@nvidia.com>, 
 Balbir Singh <balbirs@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>, 
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>, 
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>, 
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>, 
 Usama Arif <usama.arif@linux.dev>, 
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQZPR01CA0093.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:84::23) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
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
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|DS7PR12MB5982:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d723442-dd3f-4595-9499-08df5bafb4b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|18002099003|22082099003|261026121527099003|10067099003|261102123227099003|261021121427099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Q6SH/hGEfy4kpaD5qc9TgiN8Boo+OeK59UmiBWhQIghoDMbvnyA2nTONx1NbhoofTKS1UGC0ImtBDcouygZya0mEvoE8hekx9vinLLYYKN7SNW9qiwWY43lO29ZZyCvOVwc9tQm/QGqD/N99Wyrcdp3PmN3Gt7AjJra/CYBtXPQnH7Z3IQifH2ZzoH6VrwmjXt11OUkenQUCPGYJHn4+OHKezCUlxpm3J0fyuRQyEun04csmTmIPZvkZGlUKGjPpBO7sqNuBJa50nrmzdM4SB3mhS64+/fvsO9kI1qujbOzjZxjSdrWVNrsebUFK1zrzdQMa7WVj0JTrqrraiw5DAQiHhAYNuJ6Zi31ytYJV2oX872ZobZRcOMA7DxjDZwGpCkXpgWYaWJssAUl0tlgC65xyaLgfzkVMNaxa3Fq+qBh6xGql+X/Vewuwrmj94JUIuC0J2A6j7xWoRW+/GPl0hY+w44Ln5yvR9NvmA67esRwbd75hOC6dOnA0OFmXS5PfOMeEBgjTphsD/ztW3Esx5bQBoGnJKb9Ju1hbnxIhAp5rGx9AU92F3p4jMIYwRdfoDVi2FGs7CbExi7c1Wn7exPQLG5yjSrQQuri47FrPBhMeBmcTHdm2I8FKCzjEp8esSUwZ2Fn3D49ggG0gwe26zJxJ7/CSj9q2XSCVURdL/bo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026121527099003)(10067099003)(261102123227099003)(261021121427099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TmhzQlNtdGN0MXVxQmNYbW5CNUlQNHBqMFExc1FsamEwRjVGZ2xIOUhvZ01n?=
 =?utf-8?B?ZlZkUG84enNwNTkzVFVMWE03dTRZRW03cnVxSFZDWFU0dytNMG5MOHJ3anlq?=
 =?utf-8?B?cVJnTkZIUFd4cmJVS1h1NVBadENQMFhZZTROWG1OUXh5T2dvSks3aXE0MEtD?=
 =?utf-8?B?RVVoeEFabCtoUFpMVXdHR0RYYUJVcXViQ0dCRGtlU3BwNTBKQlNHSFU0a0Zp?=
 =?utf-8?B?OXROQWQwdXowWktJcm1SdXYrN3JlOW1PNVV2MEV1azE5a2hZNlBzeVFqNUtL?=
 =?utf-8?B?aTZ3RExmMFd2bUZ4b3JBcFpOUTBHL0VtSkV3b0hhdk03K3lzTU5Ua3loeFBT?=
 =?utf-8?B?VGZ6S2gxYlhlZE9OcFY3ZGZKWlpYUU1obExWaHBiOXZrK1F2UitMMENmZThz?=
 =?utf-8?B?Y2x5aGYrY21JcHB5em54MDF2ek5EK0N6Wm9NV2xidkwvTmNuS3BQQWtvQUxK?=
 =?utf-8?B?YTJnN2pRUFcybnRUVFhlSkU1MmVYWjE4Y1dVTG13THpPNzBaVkEyRUtKbmho?=
 =?utf-8?B?UXNIeC9QU3gxM21NYnVmdGZrQzU2UTF6YjhOcEQyR2tESnVrYklSUCs3L2FG?=
 =?utf-8?B?eURLaklhWGtxVTZqVllxYVZKSUpWdWw1dDdmQXVjcGhIdTJzWEIrU3YzaE1p?=
 =?utf-8?B?VHZjVlZKL0VYUk5UOHd1aDd6emJYUUErS1V0T0J5WlhZWkZrdmQxbURBSTEv?=
 =?utf-8?B?OUt2WFhmQjVLcEVJSytEUTVQOU5jSXV5OTBIMVJTdVI5aUhKSjZFdE1aVnoy?=
 =?utf-8?B?ZWZkcjZDazdjZUo4UklSV3dYWHBRWGFRNGdDUXAremhEU3hWemVtRjVDV3Rj?=
 =?utf-8?B?cXlYL25Wc0g3WG12clFJbldIU0Rza21KSHFMMXB3MUxLUkRydUE2bHhLZnV3?=
 =?utf-8?B?Z0xrMlpkbCtxa2RvMzFYemo0VHAxZ3dJSWFPMVlhZE9ldFE2OE91R21MdVFW?=
 =?utf-8?B?UytNa0RCRk1jcUFVRGpOamhVUUxkOEQ2N3VtdXlEa3BMMnVPYUluSzVvWHkw?=
 =?utf-8?B?WXhwMzZ0U29PekkzUENJRDVvWXlsT2lEdEJ4d0ErQWtnKzhJTlRkU2U1bGtP?=
 =?utf-8?B?emM1MGVsSTR6N0lKaTdRZ3R6aDFmdnZzSU1TQzNOdE10V0svNHhBSy93T2FC?=
 =?utf-8?B?ZGsvTTkrc2pkUEdTc1FEcUVEMnhOZ21yZ3ZKbG9Zd3kxeXdPVkVkNTNnS292?=
 =?utf-8?B?UFJHa0Ivd283Qm91YWxvRE1TQ1NjY1JkRTJtT0lrRlQwdDU4TXp2c1N0bW1L?=
 =?utf-8?B?Wml4YW9HSHNJMHFWYzhSMWxKRG1temVKYVFpWFB5MXFQOGhWYU16OWt1Z1dJ?=
 =?utf-8?B?V2R4T2ovYjM1bW83TTNwMGJKd201ZmFKVEF6UnNIZm52bDdxMlNwSS9sTUd5?=
 =?utf-8?B?aW1FakQwNXNKYjJOWE9iTStvUzVWblFCcjVhWDlXNHpvekJHN09PZ0J0SjNW?=
 =?utf-8?B?R1pSeUJRQVJLRzFpWGtySUNrZnN1S2xFT1NPdGhhYVdwanowNGlFQWt1Y2JN?=
 =?utf-8?B?NjV2ZDVOdURGblhiaGtuZE9JSnhwZy9tbjQ2dlBxbWN2RVJESXhYQ0xqNVJM?=
 =?utf-8?B?R2JQa2c2SitFRFhnZEhacW9qVzV5SHlVbHZPa1VqZDY3WWswV0NjTTF0TGlL?=
 =?utf-8?B?Z3BKSkppN2E1TjhNL3NBN25YajMrckI4MXYzVWhoZ3ZQUDlaTmR4eHRYTFQv?=
 =?utf-8?B?SjlZbCtaSmx4ZXRFcU43a0h1MXJhcGhGbG54RXVsbzVlaXFmT0g4eUtickFq?=
 =?utf-8?B?aGJRMFEzeGFWWXRMeW5QalAyNWsyUU8vOWJtbkpld3YrSFczVi9Jb3FNQlBB?=
 =?utf-8?B?SldwYTJPTGt5TlFpanZkbmo5UFdwWUhsVGFLYUlkaVZLaEMxcmFQbFJRc0lV?=
 =?utf-8?B?L0JwTVUzcEd0U214MTdZZmhoVFlmZ0p1Yi9kaTcxUkE5YU5HQUxaNkxxRTlR?=
 =?utf-8?B?MTZudkVuYXVpandBK2RLNWN6VjAvOVJSaXBXbWhLbE9Wbktua2tUMTcxNzV0?=
 =?utf-8?B?aWEvVWRkSWwzSWdNbE1udHlQUFVkYjhra0FNNjFZcUlDeStjeWZoZC8waDN2?=
 =?utf-8?B?Q3pVaFFLMFVpSlhHb3ppOG1BUFdFb1dHNmhZMkZMY3NOeURta0R1d09GMUNm?=
 =?utf-8?B?QlZ2ZG1JUW5WUlBsRWNEUFRLUEpzQXoxeDhhM055TWFFcEphMVp2RWpKSmhR?=
 =?utf-8?B?blhuekJhZFllbVQ2RVVBc0RMRjZxakFvRVY3RWdCdUdUY2dVdDduem1NVFFo?=
 =?utf-8?B?dWhpTmNSVlJYaWVCS2huenVCbnl4eVFJZnNOSEFJQXNkMzR2aUtKYzVwRXpk?=
 =?utf-8?Q?xQWQCBqBl7hnjBxS8B?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d723442-dd3f-4595-9499-08df5bafb4b7
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:52.1110
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T35+dvbIZ/KglzLJmRCVufpJKg1brHrhs9Vhe1YJZQX2ch4Kr/wLtAd6faSCeHBb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5982

Add a check at the beginning of the function.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Hugh Dickins <hughd@google.com>
To: David Hildenbrand <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/shmem.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/shmem.c b/mm/shmem.c
index e7dad364bc410..b464f6fa4c5d1 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1149,6 +1149,7 @@ int shmem_add_to_page_cache(struct folio *folio,
 	VM_BUG_ON_FOLIO(index != round_down(index, nr), folio);
 	VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
 	VM_BUG_ON_FOLIO(!folio_test_swapbacked(folio), folio);
+	VM_WARN_ON_FOLIO(!folio_test_rmappable(folio), folio);
 
 	folio_ref_add(folio, nr);
 	folio->mapping = mapping;

-- 
2.53.0

