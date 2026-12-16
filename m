Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451446;
	b=Y2w6/dkoyBGqEWbYqRej6HPdlyQGoeMb3x/t5qIFlvgbZOLg+q10bYScE3J4GhvL4yIq
	 FjqJlZ6zlxqTWJg5S7Ay+8B++gGcNj9Dno0hELJNljtt99meKk3V3qz9BPo4fv6poY/Tb
	 GzyTcXfy2CL20zB0bpkgvnq0Fo5izoMu6HeVvOTbFCIVI9ws4+tvFincCcvU7WjcwG1OW
	 oCnBLoC5VUK7Wg9AqXwxsiEJBYoXWl58NmTwmD1Lq8J+RbbAWk5lwVrYdYwdbO430qerg
	 mY+u4wq3fHYHYFSGA7RaiQvD0tXQcgo4Gkc6b+uPAiKWAJA1kPbspnWFmVGE9txQvZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451446;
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
	bh=bj3f+uU3FjHCEgx2AFtVHGNaOGlFWl9GRe1PK6a0Te4=;
	b=uGDqNKsK+M4B6rBlLa+zHnpU9CzeqjRPiKo+lSztLSQRv99QA8G/2RbHJc/cKwDLdg7u
	 ftm0v13+LYGGxKJ9o/vJvs7W7GsM2O8xeFmwWdGe9vBzYqCojPohR0lnrn5Wg98UPpejo
	 rAwIvsRoYJSKx0NPyZSqDNmJD+8WA6HQqdEpEcp66HOqXEuXhKl8ZWXeNHgY4zhQ1gGM/
	 DiDPYlqlCs1AbbP841RgMYbuIQcBHAkYIl4D1mGueOAJUMMF5bMqqR+1BGD62TG+ZKSZQ
	 BP7pjqXkxpvbStoJksDuiNvYr6olwII8sdda54BpSqjup6bfG3k5UannG+f8yy4AK4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pgvQa1pZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.44
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011044.outbound.protection.outlook.com [40.107.208.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1609A60706AF;
	Wed, 16 Dec 2026 20:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1609A60706AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pgvQa1pZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xDcWDFdpi+CuCU6LETCJCv4T/nx7hy1tXe0c8VqnoZEwZay5OyO8kp7ZENxzX8iUnE1n6NkE1mI9YyfKkaRmJ4l8LJP+L0Pi47b9YhvF9Qw0ZQkBhuuhuqgB3aWFg1zKIYleNc+BL4aG7yVOvInuUXuPDQmyac7zD3jqzZNZDVJS6GeHOlLZDeeLG4483gl2IV77bL+4+mprE1lOl/rhSClzuKB34MQ0RjmIx+k3eRndLPNUmipxEEj++kHsvjbtBlPKz9d0Hm2mw85ea2oAB112KSnI5ZK6llgjomAoln0gHoeptLOUCpF1ifMrTdfUA6+N69ZOQqxPiNWKHsVuYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bj3f+uU3FjHCEgx2AFtVHGNaOGlFWl9GRe1PK6a0Te4=;
 b=J5b08Cml0WsXCSVy1V+XxdVgkose8JfFdycSK6uN06Ric0395brnjcj6naRUjjz0qDf7qY/+yNAm88W5sHfDWOz85gfZ5IUkx2pHVOHscwO7OA31rtydNEI0WTAyeRcsXdj8hw0+xxBaWd4mwwvdiIR9+9IyFXCXbpUSTsNWfru2R2JtPWiPZnaB36fao44Eefdlt36mxf+UD+CfNGlpP0siz0i+7xwcO3MD7QDAmGFbB5Kpgwi7RZ5k/Z9Tn2bfCImt5XnfZz835tVuKKzDdQWisH2wPycXxL4hqNgnl7/8/NjMVbfynHwt+1QdYocecl/Z0WAdkH/Vx9W37wF+bw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bj3f+uU3FjHCEgx2AFtVHGNaOGlFWl9GRe1PK6a0Te4=;
 b=pgvQa1pZZP1/QwXjAsrpDk/3qgHse1ycSr1rLDd9ad9u8hVnQpdAVTIQZ4aMftjnp+g+IQz/OJqex78gEgZXg+XgI1kdz0CvkAwFevHigbckbgbUXNC8m11ZPjkXECdGFMWkbNgZWSf4R+Jg+bL6rmQTLefYqmuQXPoX5MFGLNIQGbQHRHmvx0obB07/9kvM7LsHrHvxvL44k/PgJ4e665OHY0G+kNMNVQtGIm69V9aD3klLXJwo8l5HCVIqCveDRGCt/qn39Kdgd+BS2n4MJ6u8FlujBvRj96WIeDbFrgYKlX1tI0hRiI4yEMmk8uzeHtDgkyg6R0AV8IzPQFahrw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS7PR12MB5982.namprd12.prod.outlook.com (2603:10b6:8:7d::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 20:03:48 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:48 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:14 -0500
Subject: [PATCH for 7.6 23/26] docs/mm: document procfs and pagemap
 behavior for non-rmappable pages
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-23-ee31b3b253a3@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQZPR01CA0092.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:84::11) To DS7PR12MB8371.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 4d288427-b9ca-471b-3496-08df5bafb204
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|18002099003|22082099003|261026121527099003|10067099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261022075727099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	0AnZBMGuYqztQU7Bs840+mOa2VPgXOkoosmlabhzAX7I1JVtDVHwF9jUVAI+iqai0WOgK2gu/CiGG/4lNnXptNDrmPsd4P6snqbdqUIK1eLH+wrtRqb5Dx0IZKRtWCY8P/r8ZT4LLGm3Dvl9GDFjuVBSfj3J113JxUmD9BncaY7WkFBcEg216WTpVmMd6cFTe3AHHpb4404hfN4NMudfMjhh7brTII+OsthqyLEexmXAOjPIVg6Tei8JA6mt66IfSrztRy+IHnHHyKy2ZGBmLIf1+Mm8ji4lf1ACuoi2ohPwyoZgeRa8b+wyI5eizskO5kzT4UU2IvpbJLPknMMi61oSDm0d54djhNRtjOwSaRk0pHxsJalU0EXL1kka1BxmD3KiteFgMeZV/7xoaI028tq3m9E9xR9MROf49D1hTJwfZVViDplCso96GxLhH4WC4suqHH1Foo/M5EqCI263ZpO6b4SNeL/PAiKinWjU1E/b2Upg0izFEo5gT/jOMQ132yb+/mGz8XKMBA+rg4bA9dM6L/mJxaDzEM2AykLoHj6cX84usKIVsCpu3lqW+/w+DQPPHmOqlwI0k1C7LkO7qw0n4zV2GzhAPm3ENGKD0pdDDtP9GJ5KBnIAo3pYO4NxILeNpkWSBxZ1H4/axjgpkwgYAL51ljIAkgxuQeJKxzo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026121527099003)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261022075727099003)(261028144727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?KzNwN3N3SFdrOWJHVmh3L1RwZjB5R1VWOTI5ZUF5bVVwQ2QwdXY5MVFPUjFj?=
 =?utf-8?B?eTk1bWdCNEREVUs5blhpQzNaK2d3OVA1NTZvNEVaTVA3Y0UrTjVMVUo5Y2ZT?=
 =?utf-8?B?a1JJaVZ5MFUyeWwwVUd2b0M3amxjUy9zdEM2c0MvVFNYemRtN0t2UHA0OVg5?=
 =?utf-8?B?U2l0cTY5a2lORVpiQ04zWDNwVFBwcGpoUUo2SEtMeEw1ZzFiNWExdlVGK3Rp?=
 =?utf-8?B?ZDFuSFh2NUMwYnFxRWR6VkhHQzNwNEpEa0w4Tmd1QU5QWDdIV3FGNk1wTUVz?=
 =?utf-8?B?YVVoaSs5MjhBTUgxN0xXQXNudWpVSUxFV2lxcENOYmlTRVdzQm9ZV3duMHpu?=
 =?utf-8?B?a2Q3VlR1REdpMHA2REZZWVpoaXozbm9maFRIS1ZzYUFXK244dnRLQ0hWMFBE?=
 =?utf-8?B?aVdMV0J2Q3J6eUFndXpPRlQ2b3J4OU14V2V0ZHBIVEEwRGcxZStiZnZIY0FP?=
 =?utf-8?B?S2p2MVBaWXBJOHhlYlQ4RVpXeEdPZDNHbWFQWU5xWUJDWTBrV0ppZlRzZ05C?=
 =?utf-8?B?YUV5emFZc3NwMmMreTlXd3pXbGFXUUhlNEY1d0gxL1dETmN6bUpiUnBXblpD?=
 =?utf-8?B?Y2JsWk8wWkFJQXpqN3lUWWdvNjczKzhvZ3B0SXR4ZXI3T0p6dHpvV2o5Vlkv?=
 =?utf-8?B?SU1rK1hBRmlUOERsUjUrcy9OeDlwQ24xMVAvTVRwRzZGRmtuRlRET3p1MEhG?=
 =?utf-8?B?eTJkZEhtR3pEcnZ0MEtkVGwyNGU5YlQvSmtjbTlaVkoreE40Sk9QelZnVkNa?=
 =?utf-8?B?Qy9BUUViaitJaFVTRXRLMGMxNVBnN1A1R1A5NFY1R01RaFZSb1MxdGY4MTlm?=
 =?utf-8?B?V3BYWWZTbnl0ZDF0QmhoWTM3WDFHQ3Nhem5JQU5HYWVqVWQ0N3lINU5HeTc1?=
 =?utf-8?B?aGRWQ2I1VGZBa25KckMxT3ZSOVQ3OFZZWjRFVDJzaTNsWUJ0SUNPYk4zck5F?=
 =?utf-8?B?T3lHM2xLcVhFSmJUV2xmaTZsQXVmL3p4clFobWRnS0lUc0I3QUZjY24zN3Rk?=
 =?utf-8?B?OFg3ay9BTFV6YWtNbjIwMloyTEMzV1lVVE0xMS9yYkRtOTNvUmVvWk5vL2ds?=
 =?utf-8?B?N1lrZ0JsSkVodnN0Zkp5b0l5Qk1GY203TzM2V2IyV3ZYak12eHVuRC9YTW84?=
 =?utf-8?B?eUlyZFIzUDZzM0ZhZnV3cVlVM0taZ3FBOVIveVlSeWt4NzkxKzV5TmN0bUtP?=
 =?utf-8?B?UnRlUzZlZXpQVTlhVFZvQUI0VWZFaXE2ZFJsOWwyc2dOOEgrY1M4SUdJRzlN?=
 =?utf-8?B?WndxY3l2QVc4NSs4cWg4QnFwa09JV1FLQ2FaLzM0M2JpQ1BkeUVBVmtac0Vl?=
 =?utf-8?B?SzBBSUtSV3VabCtDQjlRNzh4cjVNUzA5QWRTbU9IRVhWRm0xSVlrNHRxZXpl?=
 =?utf-8?B?KytLUVlianRuK3U1NllHSmVxMFdpc1FFd29tbm1KbkxpbEh5OTBYdXBISldj?=
 =?utf-8?B?Q1JJTzZaNGo2K3dBZDIzd0hXdXFNcEdlUy9rVUtWVmtJbEMyTy9SUk1ERmM2?=
 =?utf-8?B?MHV0K0k0dndIZmxKZy9JeVBGU25kUURDdFQ3c0FUeFIxbXF6RDJkcUs3eDk1?=
 =?utf-8?B?VjdkdkhBcWc2dW55QzhFMmsrTURyYjJ6K1Q0Z0d2Q1NqSGlMYWxXU1hhRmcv?=
 =?utf-8?B?UElDb1h5TjJCa2xkdXRtSSt4Nks4Q2owZEJXNmhEL01vNERkUU1Mcm9pNHBp?=
 =?utf-8?B?aEVybkltbk9QRGx2TG0zOGtIbHhoN0NtUGJBRGZQUVgybytyazhJQXJCNGRU?=
 =?utf-8?B?NTd0cThvU0tMc3doQ0xzMk9oVXIzNXpUUXk1TEd6NFlzL01WbTBYMnRWMkxT?=
 =?utf-8?B?Zy9CTmRYK0VZdi9QaFpGRGdZS0Zac29RNEVDc3dORUlVN0tTaWRCUC9FNWZB?=
 =?utf-8?B?MUt0TE9KK2RMVWgvZHJqM2t2eU1pZTk0MENqWDRwZ2lxZklyanVCaXQwUUR4?=
 =?utf-8?B?Tmplc1RNcHV4ZEZKVzBuZGVPVnRFRFlmcS9Jc1FNRzJFcklWNXRDMFMzcnpt?=
 =?utf-8?B?T3UvbFB5RFpCZ1BOWlROOTY4OENtT1lQamVvSGxaaGZYNEJBRGswc0R3ZGVM?=
 =?utf-8?B?NEhSbVY4SUtRcjlrMWJQSm52OFU1SWtRL2poMmtlaFJ0NGtUSXM3aUVyZHRp?=
 =?utf-8?B?amxCekJVZkR3eW1UNlpCcjd2M2xzcUJQMUxwQjVwSDlUZzBNSVlpWC9nZk1r?=
 =?utf-8?B?bm80amo5K3d2TVlGeWhaZnFQeEthMXd2ZENnTUcrRENmS2gvM2p3WG11RWZZ?=
 =?utf-8?B?eGNPTDFkYkZIL2hoaWwvNjNjdVhvTjdyQzNvS1V1aTIrQmZQUzJzUFJVcWQ3?=
 =?utf-8?Q?2hhM+C7/sk/oPoVHe5?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d288427-b9ca-471b-3496-08df5bafb204
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:47.5730
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OvTOwAx9nwbibS8cxsOB66DZeyMamvKnDT9JdfTMiM9rSCqLYbI7bQa/VRY8M0fq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5982

Pages that are not tracked by reverse mapping (PG_folio clear, e.g., vDSO
or driver-allocated pages mapped into userspace) no longer maintain a
mapcount or contribute to NR_FILE_MAPPED.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: David Hildenbrand <david@kernel.org>
To: Jonathan Corbet <corbet@lwn.net>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: linux-mm@kvack.org
Cc: linux-doc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org
---
 Documentation/admin-guide/mm/pagemap.rst | 12 +++++++++---
 Documentation/filesystems/proc.rst       | 13 +++++++++++--
 2 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/mm/pagemap.rst b/Documentation/admin-guide/mm/pagemap.rst
index f000296e5ab37..b48960de5d272 100644
--- a/Documentation/admin-guide/mm/pagemap.rst
+++ b/Documentation/admin-guide/mm/pagemap.rst
@@ -50,7 +50,9 @@ There are four components to pagemap:
    process. Bit 56 is clear when any page page of the larger allocation
    is *maybe* mapped in a different process. In some cases, a large allocation
    might be treated as "maybe mapped by multiple processes" even though this
-   is no longer the case.
+   is no longer the case. For pages that are not tracked by reverse mapping
+   (e.g., vDSO or certain driver-allocated pages mapped into userspace), bit 56
+   is always clear.
 
    Efficient users of this interface will use ``/proc/pid/maps`` to
    determine which areas of memory are actually mapped and llseek to
@@ -62,7 +64,9 @@ There are four components to pagemap:
    (e.g., THP) is mapped. In these configurations, the average number of
    mappings per page in this larger allocation is returned instead. However,
    if any page of the large allocation is mapped, the returned value will
-   be at least 1.
+   be at least 1. Pages that are not tracked by reverse mapping (e.g., vDSO or
+   certain driver-allocated pages mapped into userspace) report 0 even when
+   mapped.
 
 The page-types tool in the tools/mm directory can be used to query the
 number of times a page is mapped.
@@ -183,7 +187,9 @@ LRU related page flags
 9 - RECLAIM
    The page will be reclaimed soon after its pageout IO completed.
 11 - MMAP
-   A memory mapped page.
+   A memory mapped page. Not set for pages that are not tracked by reverse
+   mapping (e.g., vDSO or certain driver-allocated pages mapped into
+   userspace).
 12 - ANON
    A memory mapped page that is not part of a file.
 13 - SWAPCACHE
diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index 8696359b06498..5c7c4c3337fd0 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -525,6 +525,11 @@ average number of mappings per page in this larger allocation might be used
 as an approximation for the number of mappings of a page. The PSS calculation
 will be imprecise in this case.
 
+Pages that are not tracked by reverse mapping (e.g., vDSO or certain
+driver-allocated pages mapped into userspace) do not maintain a mapcount.
+Such pages are accounted as "private" and contribute their full size to PSS
+even when mapped multiple times.
+
 "Referenced" indicates the amount of memory currently marked as referenced or
 accessed.
 
@@ -722,7 +727,9 @@ size, in KB, that is backing the mapping up.
 Note that some kernel configurations do not track the precise number of times
 a page part of a larger allocation (e.g., THP) is mapped. In these
 configurations, "mapmax" might correspond to the average number of mappings
-per page in such a larger allocation instead.
+per page in such a larger allocation instead. Pages that are not tracked by
+reverse mapping (e.g., vDSO or certain driver-allocated pages mapped into
+userspace) do not maintain a mapcount and are not reflected in "mapmax".
 
 1.2 Kernel data
 ---------------
@@ -1191,7 +1198,9 @@ Mapped
               files which have been mmapped, such as libraries. Note that some
               kernel configurations might consider all pages part of a larger
               allocation (e.g., THP) as "mapped", as soon as a single page is
-              mapped.
+              mapped. Pages that are not tracked by reverse mapping (e.g.,
+              vDSO or certain driver-allocated pages mapped into userspace)
+              are not included.
 Shmem
               Total memory used by shared memory (shmem) and tmpfs
 KReclaimable

-- 
2.53.0

