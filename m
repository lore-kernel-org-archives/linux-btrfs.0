Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451426;
	b=AUh46w4fX4LWMP6MdQdkou9Bs9yRZ+AN+1I+Gv6+VosMWb4gOcRSMRYvvRoJOJJbFSCZ
	 9FOLZH8k2BwZQPMW6hLgGMhgEcMJ/RtH/2RiR+1ZyQw6ys40xMwetyu/SGnTYKXL4VlZ4
	 UiUAFt+mz7PbWgUn2r+Df1crPd5PPvFPI47DSkf1B+pMIbAzBatjX1PtFxE829OZte/Ee
	 Y/mspBtKkdEl2db8dIUfsvGeowwIGzWBvkwtTFO3ZgzaQWqWLT6AO3LP6jBeQyt6v37CR
	 ZKSIQDR8rM+MU/A9fYaFhR71HxR8lXv/XGOOP5TIB5uDh4UkLbzELjFqrSRS09P+Eew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451426;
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
	bh=XjUNOCBwow3OMkBWNu+Tidru9RpcQsHF/rF3n04LLtg=;
	b=31OqcYjVMQY3X4ARDVSnGK1u7SXHEi8ugcjn5Rqk2d/33G8cPWJGa9q98nDEfCJPRGm/
	 yo1qPODVY8/WbYr6Zt/3S58owvrUHx/rNxoiy/0/ZGW1j/ltnEMHn9LlNj6qb0air6CE0
	 OE237OZvNmnFD74G34Sb8nR/CuIisZ/GTBj/j1tg99zNINnDYEYWuDZueHhDmAnz2PxU6
	 kBykMHsW4f8gLgnf9iML/vIlmG3918PYaym4xTScb24S3T/e7aTc8Sc9lXlcZTtXHRnbs
	 XUxiTEXpAaG5UiGxweNXxg1gShWTUs/9HLz6lvIU/7mA/sDKNT0Uo7tJv071DOfwnyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SHpXk64u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.19
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012019.outbound.protection.outlook.com [52.101.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAE2606B54A;
	Wed, 16 Dec 2026 20:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EAE2606B54A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SHpXk64u
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pu5J+0h0cq4rI2tRsQzPB6MUI7XnqTkbA34U4LecihKuDG5+Ob7pq/dMIHQIafXrg2nR4jc1oY1Qgd10eHzROB1HeO54D1BX7wKr3RdPGRusKTU7dDqgfN9gddLl6HYXNz0Xhi7mmun4fwSbf/ZLlNhAYgVnUTZt5e6BIz41OV+dh6zpB77mIqOrPN0g6gHkhdaag1FH3wMvLugLsuCCc+TcPbXd0MkC996FEeJPKlW2iu1oe+bPqWthcl3llJ2/g1kPwwQeGqrlFyxwq6hbWudYL5iDzz5xDgqC/W15JGZ3DuBGmgz7a2SoQHnbl633FpmeXrJBh+UOZBPsqHrmxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XjUNOCBwow3OMkBWNu+Tidru9RpcQsHF/rF3n04LLtg=;
 b=F87XfcWNaGS5ylYEJbXy4oyaeHe31/R6Vy/5+vhOlTO/hZrmMAMa924n2mpBMHIguIQlbH72Dn25nGjLXur46mkKRU0hM2aFKUhRCUDsUsSXFeOgpQRoEZmSbVjBj6j7FVWwslxAUXKyXlPAbR+/QA2RFZXDXn3/HLiJA5XZCdM4cjvdPksh4pU2RPOysgpI5AUuSrY6GK0yYebjEjCOSD3FtG1BsE4Djrve7Y6KnPkWZggc42+GwcimGc3VVGaKjfEOCxCIj7o87HJO/RIwbw4sXlXqwAVhWrlbLkjL59gJ9hjpR5pcnWPRPxu1TC92J72aXGGwO/YUrjmd/2zM8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XjUNOCBwow3OMkBWNu+Tidru9RpcQsHF/rF3n04LLtg=;
 b=SHpXk64u8fU/60zHeHq+Uzessf0IqXI8jKlVJ4sG+KjkkHMHbAy7PZrTrNZGuNPMFlb1p3XdWgXbYD9Af5Boid5xLC2KXMAH7wg/UlA/JIvbcwtYittPJKm3zbVRBTQYkGGwxeXrTE6orIYAXgOVq7xEOsAaBJXNLbcZwD3z+rywoq4Sl/JEzdO1WJwtN/SAwJfRVAyV1WJ3flQxzHLnkZDU3NnHhS9A/Y0Bm8wM9ogVaOJZcOjs5JI4H6RnZ6pSrjdhpZ53C6D7d1TIrirYIpd5UsrhISDw+dBN0CBoPu5g2aBB+8s+4/rn4DcUdM+jOm6Wse9cMjhUA5HkXmjQcQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:37 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:37 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:08 -0500
Subject: [PATCH for 7.6 17/26] mm/memremap, dax: set PG_folio on devdax
 pages
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-17-ee31b3b253a3@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SA1P222CA0080.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:806:35e::17) To DS7PR12MB8371.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|PH7PR12MB6859:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d90b69c-2360-469d-aa68-08df5bafabba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|261009221727099003|261009221227099003|261009220027099003|261009223327099003|261009223027099003|22082099003|18002099003|261021121427099003|261026121527099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7ncqA5Zd8ThtH14yhl3reca2kf3nV7nShMzxC63kxB/pq4qxOp+8oNGFMPsfV5JgF8VubQv53M2ovIwJdVnOGemlea+g/exd40XdeAPlLfJgnCIcw5pDEVdSmL8QJsmCy/z8XWXEobdB/Yd2kmqaSfR46YVhdj/uCHRYp2qwfGTDSgtgA7ctFwHT52ro9BfzDppQ9EWhF2122kDkECs/ODH9oRp4lRNNHfnmjsLQ3AXmN0p9Kbfm7KcENJpLzmpPQv2lyebMatygW8JpdmS3TylgRDG+HKnNSVfBKkuhPYH1VHU7giS/P9JityfkoKFUVHpPfTb3ypg0UjlzgsIKqwTfRNKq6HSXTJPuUdfvtSUngZBjL4JBaxKtzAGi/iCZoGKqmtfEr7X/LESjnKQoFQdObmkMjndpyZhwuPs2O7K4Bbb8jL8vtjvhypFFKLyhTs/AaWeGe0aPWkyRo5GFM/KMBtj5kbtKK836QVTOLJNzZo5SNkOqK+Tvq/QU+u1Ro7TCRxUPwh3/qVgvmc6M/lQWkg1V1LuWQX9SEMusAQ6eTCIU5JsD+nQJybrJs3TquCOd+RG/W7JU3dAq7vDdu9/tZ2YsKPLbUOhxvoEkP+Q+A17ikGeGAu/UPX6Me09/rdTK4ww6rfN6dIeWMQXEhNy7vrK9eJ+UQl3ePX14X8M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(261009221727099003)(261009221227099003)(261009220027099003)(261009223327099003)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cDM3UmRGUDBmS29LY2NYVjV4U1d3cGVVcjAwZlVpWnBoOG1jTjJ0bXUxUk5q?=
 =?utf-8?B?TEFUZ3VkeDRCK3krVUFYVVlybzBFWElzbzVoZ0c3YjBWYXA2TDZrT1Z1aEx1?=
 =?utf-8?B?USt0b3BFeWRVYWpkaFZXM2U1bGlESWdnYTR0Wm9ZZmhYV1FOWGV3ajd1RGpR?=
 =?utf-8?B?REwxRS9QRlBUMm56MStzNWIySE02ZXBpVnhpeE1uNkEwQ1NxTFhkSThUREQ5?=
 =?utf-8?B?TTg5NDY2MFdaRkpUZXlHdDlOZnRPWGtxRVBaOS9DVG1ZN3Bkak1oZHNjTHJH?=
 =?utf-8?B?MGUraDNzcHprSmowV3dVMGxpUVgwUldOdXVPdDYzOGJMck1yRU5JRU0yUXVZ?=
 =?utf-8?B?Nk5CLzZLY2cxSjcxUWtkWGI4TDBCb25ncnNrUmRUYW9ITGJsM1J5RVA4Q2tT?=
 =?utf-8?B?TjlzS2taMi9QOEJUWGhCU1pTMWxzbFRtN3NKRlZKRWNNNFVCRFcrc29BSUlr?=
 =?utf-8?B?ZDFKbXdldWJRZStqZ1FvbEdyanc4SGswN3d3V2g2QzNhMGQzQmxMOVMvdXhu?=
 =?utf-8?B?MnhzdzMybEhrdWJlNEwyVERaTnJtUUd6ZHZIVS9LR0M2MjhOM291R0lTZDEx?=
 =?utf-8?B?bFJMNHpZVklxNnphd3Y0ZHUwd2hpNzZEUUNuSlJRZmxOcmd3dkpEY3NXTjRz?=
 =?utf-8?B?anV5VFRpTU9sRFkwdEZpbllvNGQwbUI2eUQ0T1lGTkU5U3FKZmFtUkJRNk1v?=
 =?utf-8?B?RkhZUStmZ0t1cStCQXgvaFkyZFF3YkN2Y0pUbC9XMytYcjZSSHM4OWZ0U2V5?=
 =?utf-8?B?MHVTOW5icGxyRWVQd3dOVklrWlRRck4vQ0pEMDJTYVREZExJbGVaQUtuV3pj?=
 =?utf-8?B?eG5iQWZWaDVYb291b05sd05kYi9YdGErZ0lPd1hzWVhiaXc1bjY0U1RLMXk0?=
 =?utf-8?B?aTZ1TUN6c0I4ZnVVcW1FQktWMlV6OE54QlM0Vk5nbHZIRURaNzNPajFlRVlR?=
 =?utf-8?B?RG8xSU51aVIvSUZRWENsNmFTY0JXdlQxak1VejlST3BYWVR0aDgwMUpPZ1Zn?=
 =?utf-8?B?YXFNYzhyMFkveFUxNTlXcU9sUkFmSTFYYlAzWTEwT2s3SEhkOGNTUGVjbVVl?=
 =?utf-8?B?aFVMRDU1eGFoSy9aeWtTSk1jSnFPZGQvSjFhVE94QytUbzdTU1FpR3BvOElm?=
 =?utf-8?B?UXlWSXRvNkJUa0Y2WE5ic1VlRkdnWkJYQzNsM3luaDY5d0ZmS0E4VndrSW56?=
 =?utf-8?B?cm03RHZyc3ZqeGFzaFVIK2FrQVFsamx0ejhUZXVLMzlPR2ZLdUpCNXoxNHVK?=
 =?utf-8?B?NnBwSGRJR0UxelQ2cWs4cVp1UGlvL3hLNll5QU9tTGhJcjZEQjJ3WWxucENN?=
 =?utf-8?B?OEhBVHZsTExmWUszMGN1RytRTThHUVZkSVlqeHMrcHNXam1rN2ZPY0FVRlR5?=
 =?utf-8?B?d3ZwckFDdElCZFdDYkFJZnZvMHFiMXZiNUJVeXd4OTRmY0l6SDZDNmkwWHhy?=
 =?utf-8?B?NlBJUjJqY1gwWFg4RzR1aHNvNU9CaVVNVHlXRXlGVE9aYzljQ2ZiNHRyay90?=
 =?utf-8?B?ZEYxa216UzhrbW1jTSs1V3NMaXhLcEhqcjNZQ1J4YnNKbDVaM3pMWmk4VVFn?=
 =?utf-8?B?UkpIYTNnYXVnbjhCVEZENHloRFAzL1AyckNLUyt3emFwT3lzSWpZN0ZzNmFk?=
 =?utf-8?B?aWsxWm1uTDVGQzI0NDd6UWZKUGhVeHRiWWo1bEI5K1BET2dJT3l0UWtXSy9M?=
 =?utf-8?B?RDdiTVpmNVZmZXg4eGwybE1DcEk4Z2hDcCtrNU5nRUNTQ1FqWnpYMnVQYzdV?=
 =?utf-8?B?UFdqbGI1Q3gyYi9WR3d5eXRHQmRvMlZvRkxPVnRnYmVKdlg2SkYvNEJvWmlG?=
 =?utf-8?B?aTJUcjA3TXZ6cU0vNGowekx2NTFRbldJN0hFNWRWOXFzMlJmR05RcVNaRlVF?=
 =?utf-8?B?R3pjSld5OWxBYXhiaUJBVWtRNkRXUm1OajduYXRMdG5oWC82Mm42S2kveG1M?=
 =?utf-8?B?TVAxcDUvVEdITE9uVGRsampKcjZuUEdLTmFPNDVkSTVvK01HQ04wdERlOGRJ?=
 =?utf-8?B?WFRrVHYvcjBqV0lsUjRZNktjMm9kTVRhVy84QXJ3UmNtTE5CYkZtYTRaZndW?=
 =?utf-8?B?REhhV04zcGU0WUZ1VS9IWDJJYjRQejEwcExwTHE1aUVScTNEa0l0bHFlRDgv?=
 =?utf-8?B?aG9EOEZkV0tnWkpmVXZqYnF5Y241aGhXRDFROE5GNnI2RVF4aVFvUXQ5WkFX?=
 =?utf-8?B?K1ZlbE1USXdHV1lpMmxnWmg2N1ZBY0tyQlo4S0J3OXl1ZndQS0cxTHNzTWpU?=
 =?utf-8?B?ZW9aN2RNbGVCR3BZN005Z2xHOWh2cEFFRG1jNHVSeHdBendHZ1hpZXpSVlJP?=
 =?utf-8?Q?qq75+u+MXI341HWOX+?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d90b69c-2360-469d-aa68-08df5bafabba
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:37.0358
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: emLM+PGRcgInV5GPkQHSGC+94oYn2S159oHeYGT3nvrl8bn4AXVL582ISamAEntx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859

devdax pages are rmappable folios, but they share MEMORY_DEVICE_GENERIC
with non-folio users (mshv_vtl and Xen unpopulated). Add PGMAP_FOLIO to
pgmap->flags (valid for MEMORY_DEVICE_GENERIC only) to identify
folio-backed pagemaps and call __SetPageFolio() in
memmap_init_zone_device_pages() and memmap_init_compound_page() when it
is set.

dev_dax_probe() sets PGMAP_FOLIO and uses devm_add_action_or_reset() on
static devdax devices to clear it on unbind or probe failure, since their
pgmap survives unbind/rebind.

For devdax pages using vmemmap optimization, check pgmap at vmemmap
template allocation time per section and set PG_folio accordingly.
pfn_is_pgmap_folio() is added to tell if a PFN has a pgmap and PGMAP_FOLIO
is set in pgmap->flags.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Dan Williams <djbw@kernel.org>
To: Vishal Verma <vishal.l.verma@intel.com>
To: Dave Jiang <dave.jiang@intel.com>
To: Alison Schofield <alison.schofield@intel.com>
To: David Hildenbrand <david@kernel.org>
To: Oscar Salvador <osalvador@suse.de>
To: Andrew Morton <akpm@linux-foundation.org>
To: Mike Rapoport <rppt@kernel.org>
To: Muchun Song <muchun.song@linux.dev>
Cc: linux-kernel@vger.kernel.org
Cc: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org
Cc: linux-mm@kvack.org
---
 drivers/dax/device.c     | 16 ++++++++++++++++
 include/linux/memremap.h | 14 ++++++++++++++
 mm/hugetlb.c             |  2 +-
 mm/memremap.c            |  4 ++++
 mm/mm_init.c             | 11 +++++++++--
 mm/mm_init.h             |  2 +-
 mm/sparse-vmemmap.c      | 15 ++++++++++++---
 7 files changed, 57 insertions(+), 7 deletions(-)

diff --git a/drivers/dax/device.c b/drivers/dax/device.c
index e52f4886fbaa4..8d0e465593dc2 100644
--- a/drivers/dax/device.c
+++ b/drivers/dax/device.c
@@ -377,6 +377,13 @@ static void dev_dax_kill(void *dev_dax)
 	kill_dev_dax(dev_dax);
 }
 
+static void dev_dax_clear_pgmap_folio(void *data)
+{
+	struct dev_pagemap *pgmap = data;
+
+	pgmap->flags &= ~PGMAP_FOLIO;
+}
+
 static int dev_dax_probe(struct dev_dax *dev_dax)
 {
 	struct dax_device *dax_dev = dev_dax->dax_dev;
@@ -428,6 +435,15 @@ static int dev_dax_probe(struct dev_dax *dev_dax)
 	}
 
 	pgmap->type = MEMORY_DEVICE_GENERIC;
+	pgmap->flags |= PGMAP_FOLIO;
+
+	if (static_dev_dax(dev_dax)) {
+		rc = devm_add_action_or_reset(dev, dev_dax_clear_pgmap_folio,
+					      pgmap);
+		if (rc)
+			return rc;
+	}
+
 	if (dev_dax->align > PAGE_SIZE)
 		pgmap->vmemmap_shift =
 			order_base_2(dev_dax->align >> PAGE_SHIFT);
diff --git a/include/linux/memremap.h b/include/linux/memremap.h
index 2f95ac90e4ba0..b378cd5b682c4 100644
--- a/include/linux/memremap.h
+++ b/include/linux/memremap.h
@@ -109,6 +109,8 @@ struct dev_pagemap_ops {
 };
 
 #define PGMAP_ALTMAP_VALID	(1 << 0)
+/* MEMORY_DEVICE_GENERIC only: devdax pages belong to rmappable folios */
+#define PGMAP_FOLIO		(1 << 1)
 
 /**
  * struct dev_pagemap - metadata for ZONE_DEVICE mappings
@@ -304,4 +306,16 @@ static inline void put_dev_pagemap(struct dev_pagemap *pgmap)
 		percpu_ref_put(&pgmap->ref);
 }
 
+static inline bool pfn_is_pgmap_folio(unsigned long pfn)
+{
+	struct dev_pagemap *pgmap = get_dev_pagemap(pfn);
+	bool is_folio = false;
+
+	if (pgmap) {
+		is_folio = !!(pgmap->flags & PGMAP_FOLIO);
+		put_dev_pagemap(pgmap);
+	}
+	return is_folio;
+}
+
 #endif /* _LINUX_MEMREMAP_H_ */
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 1247da08a90fb..d9a59c84460e9 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -3472,7 +3472,7 @@ static void __init gather_bootmem_prealloc_node(unsigned long nid)
 		prev_h = h;
 
 		VM_BUG_ON(!hstate_is_gigantic(h));
-		memmap_init_compound_page(page, pfn, zone, huge_page_order(h));
+		memmap_init_compound_page(page, pfn, zone, huge_page_order(h), false);
 		init_new_hugetlb_folio(folio);
 
 		section_set_compound_order_range(pfn, nr_pages, 0);
diff --git a/mm/memremap.c b/mm/memremap.c
index f8ba2b4bda5af..a8ac234d8cbc2 100644
--- a/mm/memremap.c
+++ b/mm/memremap.c
@@ -278,6 +278,10 @@ void *memremap_pages(struct dev_pagemap *pgmap, int nid)
 	if (WARN_ONCE(pgmap->vmemmap_shift > MAX_FOLIO_ORDER,
 		      "requested folio size unsupported\n"))
 		return ERR_PTR(-EINVAL);
+	if (WARN_ONCE((pgmap->flags & PGMAP_FOLIO) &&
+		      pgmap->type != MEMORY_DEVICE_GENERIC,
+		      "PGMAP_FOLIO is valid for MEMORY_DEVICE_GENERIC only\n"))
+		return ERR_PTR(-EINVAL);
 
 	switch (pgmap->type) {
 	case MEMORY_DEVICE_PRIVATE:
diff --git a/mm/mm_init.c b/mm/mm_init.c
index 17eb6578b0199..1b8f0e9a53445 100644
--- a/mm/mm_init.c
+++ b/mm/mm_init.c
@@ -737,18 +737,22 @@ static void __meminit memmap_init_page_from_template(struct page *page,
 }
 
 void __meminit memmap_init_compound_page(struct page *head, unsigned long pfn,
-		const struct zone *zone, unsigned int order)
+		const struct zone *zone, unsigned int order, bool set_pg_folio)
 {
 	unsigned long nr_pages = 1UL << order;
 	struct page template;
 
 	memmap_init_page(&template, zone_idx(zone), zone_to_nid(zone));
 	prep_compound_tail(&template, head, order);
+	if (set_pg_folio)
+		__SetPageFolio(&template);
 
 	/* Initialize the head page. */
 	__init_single_page(head, pfn, zone_idx(zone), zone_to_nid(zone));
 	set_page_count(head, 0);
 	__SetPageHead(head);
+	if (set_pg_folio)
+		__SetPageFolio(head);
 
 	if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
 		nr_pages = VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES;
@@ -1105,6 +1109,8 @@ static void memmap_init_zone_device_pages(unsigned long start, unsigned long end
 	struct page template;
 
 	memmap_init_page(&template, zone_idx(zone), zone_to_nid(zone));
+	if (pgmap->flags & PGMAP_FOLIO)
+		__SetPageFolio(&template);
 	memmap_init_zone_device_folio(page_folio(&template), pgmap);
 
 	for (unsigned long pfn = start; pfn < end; pfn++) {
@@ -1150,7 +1156,8 @@ void __ref memmap_init_zone_device(struct zone *zone,
 	for (pfn = start_pfn; pfn < end_pfn; pfn += pfns_per_compound) {
 		struct page *head = pfn_to_page(pfn);
 
-		memmap_init_compound_page(head, pfn, zone, pgmap->vmemmap_shift);
+		memmap_init_compound_page(head, pfn, zone, pgmap->vmemmap_shift,
+					  !!(pgmap->flags & PGMAP_FOLIO));
 		memmap_init_zone_device_folio(page_folio(head), pgmap);
 	}
 out:
diff --git a/mm/mm_init.h b/mm/mm_init.h
index 9ee9bcb8e6722..26c3b523e013b 100644
--- a/mm/mm_init.h
+++ b/mm/mm_init.h
@@ -103,6 +103,6 @@ void memblock_free_all(void);
 
 void memmap_init_page(struct page *page, enum zone_type zone, int nid);
 void __meminit memmap_init_compound_page(struct page *head, unsigned long pfn,
-		const struct zone *zone, unsigned int order);
+		const struct zone *zone, unsigned int order, bool set_pg_folio);
 
 #endif /* __MM_MM_INIT_H */
diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 82282a316389b..31c0813d285c4 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -151,7 +151,7 @@ int __meminit section_nr_vmemmap_pages(unsigned long pfn, unsigned long nr_pages
 }
 
 static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
-		int node, struct vmem_altmap *altmap)
+		int node, struct vmem_altmap *altmap, bool is_folio)
 {
 	const unsigned long pfn = page_to_pfn((struct page *)addr);
 	const unsigned int order = pfn_to_section_compound_order(pfn);
@@ -159,7 +159,7 @@ static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
 	void *vaddr;
 
 	if (vmemmap_optimizable_pfn(pfn, order))
-		return vmemmap_optimizable_pte_populate(pte, addr, node, false);
+		return vmemmap_optimizable_pte_populate(pte, addr, node, is_folio);
 
 	if (!pte_none(ptep_get(pte)))
 		return 0;
@@ -265,12 +265,21 @@ static __meminit p4d_t *vmemmap_pgd_populate(pgd_t *pgd, unsigned long addr, int
 int __meminit vmemmap_populate_basepages(unsigned long start, unsigned long end,
 					 int node, struct vmem_altmap *altmap)
 {
+	bool is_folio = false;
 	pgd_t *pgd;
 	p4d_t *p4d;
 	pud_t *pud;
 	pmd_t *pmd;
 	pte_t *pte;
 
+	/* check if pages from this section need PG_folio set */
+	if (start < end && slab_is_available()) {
+		unsigned long pfn = page_to_pfn((struct page *)start);
+
+		if (pfn_to_section_compound_order(pfn))
+			is_folio = pfn_is_pgmap_folio(pfn);
+	}
+
 	for (unsigned long addr = start; addr < end; addr += PAGE_SIZE) {
 		pgd = pgd_offset_k(addr);
 		p4d = vmemmap_pgd_populate(pgd, addr, node);
@@ -285,7 +294,7 @@ int __meminit vmemmap_populate_basepages(unsigned long start, unsigned long end,
 		pte = vmemmap_pmd_populate(pmd, addr, node);
 		if (!pte)
 			return -ENOMEM;
-		if (vmemmap_pte_populate(pte, addr, node, altmap))
+		if (vmemmap_pte_populate(pte, addr, node, altmap, is_folio))
 			return -ENOMEM;
 		vmemmap_verify(pte, node, addr, addr + PAGE_SIZE);
 	}

-- 
2.53.0

