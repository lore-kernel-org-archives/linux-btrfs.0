Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451460;
	b=Gf4QWHbYFKqOTM0cscGh91xDqmEJO078c8NIr07jcjPY2hprjNqh1bKYEmfZqHMRBSdC
	 0Ejk9OIjztFw15qB10QjGENVRGyXu8E1zEVr1QvELYjHuwI6usukuiVEoXEGMOUfLzUa/
	 5vKyBakgdeCcqDF0yrueMT1KZ1qibZRuozDlK25bazc8rOBRoZvX8W2l1A+aryt5NBBPq
	 9V5sSWfC97U1mUfRocXtkHTQoieMG5KTYMMfZH3TfaHQpqZijeVAYwgdp46jcqa3QzTwF
	 ASem+e1eOpdgI3U8UVlqLIfmgxH0YTN+ecsLccpQlZoB4TGlbt3a0z4qZKVBRAhX/sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451460;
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
	bh=2yHn1HSsIVAUYTy1dnNNL8YeyUV0tBIng6GHXud7VSI=;
	b=d2Ljy8zaBA4AYyNF7VsDQMflZpeF1cGm2C7t8C7ydJzp+cZ9jXe4AK0YxBiu92fz9wLW
	 GefUQ/Q6D05PuHyUgVsXtjlSDovrDKtyZZXHMH/RBx6bLb6lSTGLhK5gg7fu4GZu5Mw7N
	 6X3W+EfMuqsD0xY6DUdChKpMCkGBQ1qo2xNrf6ALjErbuGzxBVivo4xMvwSAYdtu5qDCx
	 LEXENuu61CK39uEmiL79v1Sk5VZQ848n9buGaAbs4fEV2rgtsLxpxAOeje0BUUFoZT51y
	 HxSAMggMr2g1QIQwaAzZHAJpFj+9qGNlna5nZ2pNanYw8QxrRK5aB2x+p3ao9EdrrRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WkSSh93u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.44
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012044.outbound.protection.outlook.com [40.107.209.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB15607394B;
	Wed, 16 Dec 2026 20:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB15607394B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WkSSh93u
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QI1zP/quhKZGrxIzI5xf9kkaX8/R5hwoBnbeBeTdHHWWO3FaxcY8KXBsIpuaGJ2Qspae3GgyE/wrqDpAdzzmpSynZACb98a7MstmZBoCEb+qYDaGP4E7QBeBSfayU0OueiMXwJmyBBGBJRJfeGISlET49l8k5wBl3O/G1Kx1VcLK4njQh0i5ATsHFT0FPOHeM2zfsNWSiw6h1YfGMfK9+qpLpN5oPvQbL1fBwNhiR9wXra7PF84FpQwCf4MpPKEnMNC252eMyMMt7wL8/GSN3Qle+G9uoNWXCd05oKDBiNsn0/sX9Kry/qeUQUrVr1376O2nQ8Ceyf5aI0n0Kh/rfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2yHn1HSsIVAUYTy1dnNNL8YeyUV0tBIng6GHXud7VSI=;
 b=EmcRklJtclVNbgduFGzWWvuW5a57eCW9YV/i6uOhhGDx68D9G0GBStZAMcP+xmfu/wui2SojinxodM8dh3qXhEEn85ksiOUrCQykchsI7hlIjXa9Ms91nBpNn2RqryDA2FwryjdSRtkOfSrER/u0osd/u87XqMPdVDJ/uGt/zmwcxDZQV9Qfq6KjDYy7UEGbMpPUWqlV4nNKs0/tTG7o7RQouZ/VpPnSuuI02tVdVAAlA+rfx0hy+AK5fvYvK08sgapjGGJnlXPQJ4mEcnvc+kUdJfQ/yY90z13WW4D1lvSoDvTo0Rr5SOyl9Gkkeg853cfy3Sw7QYqPlnEh8z1Ncw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2yHn1HSsIVAUYTy1dnNNL8YeyUV0tBIng6GHXud7VSI=;
 b=WkSSh93uK8rS62dprVUxhxojTuvwNGqM3mzLptwmmcXBINd0HCPc2J0EMjVtchDcc1xQNNazp+b59aQrdwlLNOH3x1pGhsfJWrnj4nrV1TSa/dBwT/ihShlLu8B5IqpnnOBE41y7XZINQztR4PsJPevkRi7wltQNjblPkFgtX1ERqsHjYqtI5dhUbO1hskiH8eQUemeMR8Y4NL+czUtY22QBqeiM2wK1LsE1tJCKBKkqToztiIM0dOFXlsp/xyGLogE6K64tiXw2T/V+ZADeZb7k0wVb3oeFidv0VGnXBcUJOkd2yBme6t5tnNbM1lzp5n9E1PNAV9e7xt8/veaKsQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:46 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:46 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:13 -0500
Subject: [PATCH for 7.6 22/26] mm: skip rmap operations for non-rmappable
 folios/pages
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-22-ee31b3b253a3@nvidia.com>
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
X-ClientProxiedBy: YQZPR01CA0158.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:8c::21) To DS7PR12MB8371.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 36e02587-91fa-47c0-88e3-08df5bafb12f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261026121527099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XpMVc/mIizwPrtBGIFdvUoYg4fNcWXDoo6DXy5RLfl1VpO8RbV5cgb384i4tfvd/+S1ckHmz01eOMOrtfQQInSNJCKKO9P0XMEkA6GTZSpBj2iTL1Mu2bQbz0ipiFZ7464blTbg505gyTQrC04GtW7clPbzktU+aeuM6s/B05V8rHgv8Bn3cPh4riMkR8Ry9YcI/viT1zrAzsdRkTcUZjcXD5/SQvCu8YtPEfNKITNXtiKNu2ous3YwzRp5g/veR7DeubXQyjHpPI+MHdvTskaYKYnoQ8JAOtMVkwl5TWGLxIB4X+gNRjQlrzW8HN8iq8eIf+c5NVNQx9O/bFdW0vb34oJvi4UZtHXT0hZ2BicQCZ6ZggGzSOsHEjE+CtDr19YL13oSzpF9avDDY8CwV+Zk3BJZr+xTMvWUYWjvGDBpZAOoAx52nuIALUKp/vijo+gMDijypdVyv/8Xi0GqYWSAsDH5Ptyg3i+3LsR+zBcwgtecdDzB6BdK+0UXRiyRQVMBnyg965megBy/StPJSkSmfuzGI3Zg7AQsx7FFaAScreXVbx0oZkWXQMJvUoTyjgiJpIFREFrzV51JGdYDKxi4avNKCeM7t8oTuMr85MA6kCvKMP2kzc9qqdXUCJWO9MKWN9uiswLPPT7n782Y661zV2C/MMMTNFJUiO7NevFo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NzVQQVhlVWJndi91amV4Qll4RmsyY3hXMWM1cE14Wm9FbGJqaTVEQVFiWmhK?=
 =?utf-8?B?WGZ2NFhHM3loUzVkM3NZekVoeDFWcmdGSXNDNVRYeUZraGczMElKeDY1RlY4?=
 =?utf-8?B?S3drWEZhWmxTK2RLK0JkcCtQNUVsRnl1bG81Wkh0M0ZsOEtjSzNZOXdGc1Vi?=
 =?utf-8?B?NVBDdEJnRk12RUNtdFNjTXRQdTBwSGJDWU5MY21ndVJFMzV4L2RFbzBZcFdt?=
 =?utf-8?B?S0ZNbGlqQ1Bsc2ozRmd4MlhmdzhWV05pR0dNVVNXWGFzODZ2TFM2ZHhCZ24r?=
 =?utf-8?B?MUFnaUlIa3VUblVCbGpzazdSVFpDalIwR1JWMmtHSVdZajYzd0wzcCtoSGRw?=
 =?utf-8?B?cklPakRLWXhaMENNYzRDeG9sMUx6SDNTdlhOK3V2TFN5ZytnQkRkNGNuaTFC?=
 =?utf-8?B?U1VTUVRQWDdXb3ZZb1VZU1BOeENCZFdrbDljWStlQngxSUw5NWVCekU5M2p5?=
 =?utf-8?B?eG5MRjFLOGFyQXFFUmJ1RzZVY051R1N6NmdNODdHQnRnTG91ZDBiOWVLaGIv?=
 =?utf-8?B?SDZvMDFudjIzUzlEVFlQR1hDeFFpMFVBNk9oRDhuYUFrb3VxaFVwVGFuTktx?=
 =?utf-8?B?eTBSekIyZVVQVDIvRU1wWWZ4bGtRV2Rjcmh4SjhPTGFvd0ZFU3kyamgwUDB4?=
 =?utf-8?B?TFZyV0FzbzFZUURYRkZsdW1qTW96RlhGbUY2ZVA3UEJQWXdRZjR1dmkrV2ZY?=
 =?utf-8?B?bllVdHd1VWl1Wk5OTXRoNC9jQXA0RTFENkNIZlhiY1lGWm9sSWdLbmY1MC9E?=
 =?utf-8?B?MzVDY2NpcVE0Rkl0UWJqcDQySE1OL1lkcVc2N3M5MVk3anlna1d2VWRiaDZE?=
 =?utf-8?B?MUlZZGhpZkxSbnBpTDBjTWZ0a1l4TDdNU0ttWlp0V0N6eVcyMmh5Z1FGTkcy?=
 =?utf-8?B?V3hPL3d1OFhnSEdWaDR6cndzdEJmTTNsUEkzRmlzRlZxa1d6ZU8vekpQb1lu?=
 =?utf-8?B?T3BlK1E1YUc4RTBuSmVWZ2ptRlN0ajRUWGZxdjN4bDNJRThTcHJvQ3BxUVh1?=
 =?utf-8?B?RWZUR3dLUTFCeFFsREdzOG9NUjhYWGswYzM0dG9WSGhVZURjSVpOcEc4Vk9t?=
 =?utf-8?B?MXdFTFZGT3JTOGkwWm9wYlptODBBT1Z2dFEwZzdaNVk1YjY4TStMSDRVV0xj?=
 =?utf-8?B?NVFxVXFMZHMwS2h2SXJSMWNuTHlJNmJpdVJTWlZPejFxKytCRTRZWTlKMTlU?=
 =?utf-8?B?RTQ4eWtVV2taZkdzUHhQRXNwNWhMV3NNY1Z5Z041b2FsNXFLTXVIYXZpMnN0?=
 =?utf-8?B?RzU1MXZmalpEL21Za0laU2RwTnJJOEVyRGJNcU5wV29KSlY1TDMyYWI3VFVR?=
 =?utf-8?B?RzJ4WGtNN0hnM2JYUEh5WWRmdExpQ2N3ZVpkT3VpMUdlN2lxMUNWR3RzMHE1?=
 =?utf-8?B?TUlnbThVWVpSVVlmUVFGL3dmREIyZHg5QWFxQkxRWmxabzRLT2lwVlRIM3hO?=
 =?utf-8?B?UWl4cndrd1hNNlpmd2NCbW5SUDZsYzl1M25RWlQzVHlVbXEwQXQ2dG9iY3JM?=
 =?utf-8?B?YldIcFF2OWRpNUoxdk1qelBndmJVcGtSdHJzSXRIa3dBT1dwc3gwa2c1ejIv?=
 =?utf-8?B?Nm5CdzEvamY0L3hkdG1iTGRQNHJzdnZpOEhFSHh3TVZsaFJvTGZZZFR2TkRh?=
 =?utf-8?B?R05EQVErL05zNzN2anZhTGYzWjFyek5IRk9lUXZPektRbnJZMXhWUVNLSzlD?=
 =?utf-8?B?UDVmYWI2eEZMdm03M0RqaDN0VDBUZEtXUHZGc1VtMmhEVXlZRk1TcDhiU0N5?=
 =?utf-8?B?ZzJFMlJmRmtkVGNBVTRULzRoZXV1Sk16a29abVJMWGw0NGlwT0tiNTNnTTJF?=
 =?utf-8?B?L3RCeHNESjVsbnpHTE43cUNGWGJ0UHBmRWhrQlB6V2RvcVI3VlhuRmIwdmk1?=
 =?utf-8?B?MExlL0toWkFTV1U4QSsvZDBnWFc1a1lTRVJac1FEL0JCV2FteGZmdFlvUGEx?=
 =?utf-8?B?UXZ0b3N4L3Z0aFN5NFM0VFlDdDFzY1dGbDFFRUpsaVpsenA1TVNpNW8wU1BK?=
 =?utf-8?B?ek1KWHNhbEwrV1hkZXRHWXR0dEg1UUhwUDNBcHF1K3RySmVySE0rRE5CMUh6?=
 =?utf-8?B?UXNGN2o2VW8xdWM1UVJiR0MwNlZHY3IzYkQvVGxJT20reDQwcFhVSmNOSzVm?=
 =?utf-8?B?dVZTTHR3cXVmb3dtYmNYeVN4djFnRVBoeVdWUGRhQzhBcVErVjhuTDl0YjBN?=
 =?utf-8?B?RUFIQThuU2MzZU95cHA1MnE2Z1dFMWtmSlNKN0xROXhFYm9rUy9LQ0pSMEhx?=
 =?utf-8?B?TmRZU1JDbXVLYTZRS0JPaThZRWRid1h6L3c2aU5zSTJEeGNDSFJIQ3J0WmtM?=
 =?utf-8?Q?cdyTAP4MJXoLwqY5bU?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36e02587-91fa-47c0-88e3-08df5bafb12f
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:46.2165
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qd22hwGNT3u/92dtfCf+7JtfDGxRlPCzrZGjnri8AGOrIkeoM4WtuzCaltE9TI/8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859

Non-rmappable folios/pages can be mapped into user space through
vm_insert*(), remap_vmalloc_range*(), or driver ->fault() handlers (e.g.,
driver buffers, vmalloc memory, vDSO). They have no anon_vma or page-cache
mapping for reverse-mapping walks.

In general, gate rmap add, dup, and remove calls on folio_test_rmappable()
so mapcount stays balanced across insert, fork, CoW, and zap. Refcounts and
RSS stay intact.

Other changes are:
1. do_set_pmd(): fall back to the gated PTE handling path if a
   non-rmappable PMD-order page is encountered, since non-rmappable
   PMD-order pages are expected to be mapped via vmf_insert_pfn_pmd() and
   no in-tree driver returns PMD-order pages via ->fault() to use
   do_set_pmd().

2. mlock_pte_range(): skip mlock/munlock for non-rmappable pages since
   munlock runs during rmap removal.

3. __folio_page_mapped_exclusively(): return false for non-rmappable pages.

4. document that folio_mapcount(), folio_mapped(), and
   folio_expected_ref_count() do not track user mappings of non-rmappable
   folios (other than hugetlb).

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: "Liam R. Howlett" <liam@infradead.org>
To: Lorenzo Stoakes <ljs@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org
---
 fs/proc/task_mmu.c |  3 +++
 include/linux/mm.h | 23 +++++++++++++++++------
 mm/memory.c        | 24 +++++++++++++++++-------
 mm/mlock.c         |  3 ++-
 4 files changed, 39 insertions(+), 14 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index cfd677c078b96..f11dc53e0ee7b 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -1881,6 +1881,9 @@ static int add_to_pagemap(pagemap_entry_t *pme, struct pagemapread *pm)
 
 static bool __folio_page_mapped_exclusively(struct folio *folio, struct page *page)
 {
+	if (!folio_test_rmappable(folio))
+		return false;
+
 	if (IS_ENABLED(CONFIG_PAGE_MAPCOUNT))
 		return folio_precise_page_mapcount(folio, page) == 1;
 	return !folio_maybe_mapped_shared(folio);
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 33712dfffd373..7149d263f5324 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -2129,6 +2129,9 @@ static inline int folio_large_mapcount(const struct folio *folio)
  * For ordindary folios, each user page table entry (PTE/PMD/PUD/...) counts
  * exactly once.
  *
+ * For non-rmappable folios other than hugetlb folios, user mappings are not
+ * tracked.
+ *
  * For hugetlb folios, each abstracted "hugetlb" user page table entry that
  * references the entire folio counts exactly once, even when such special
  * page table entries are comprised of multiple ordinary page table entries.
@@ -2136,7 +2139,7 @@ static inline int folio_large_mapcount(const struct folio *folio)
  * Will report 0 for pages which cannot be mapped into userspace, such as
  * slab, page tables and similar.
  *
- * Return: The number of times this folio is mapped.
+ * Return: The number of tracked user mappings of this folio.
  */
 static inline int folio_mapcount(const struct folio *folio)
 {
@@ -2155,7 +2158,11 @@ static inline int folio_mapcount(const struct folio *folio)
  * folio_mapped - Is this folio mapped into userspace?
  * @folio: The folio.
  *
- * Return: True if any page in this folio is referenced by user page tables.
+ * User mappings of non-rmappable folios other than hugetlb folios are not
+ * tracked and this function returns false for them.
+ *
+ * Return: True if any page in this folio has a tracked mapping in user page
+ * tables.
  */
 static inline bool folio_mapped(const struct folio *folio)
 {
@@ -3314,9 +3321,13 @@ static inline int folio_expected_unmapped_ref_count(const struct folio *folio)
  * @folio: the folio
  *
  * Calculate the expected folio refcount, taking references from the pagecache,
- * swapcache, private data (folio->private != NULL) and page table mappings into
- * account. Useful in combination with folio_ref_count() to detect unexpected
- * references (e.g., GUP or other temporary references).
+ * swapcache, private data (folio->private != NULL) and rmap-tracked page table
+ * mappings into account. Useful in combination with folio_ref_count() to detect
+ * unexpected references (e.g., GUP or other temporary references).
+ *
+ * Page table mappings of non-rmappable folios (other than hugetlb) still hold
+ * folio references without incrementing mapcount, so they are not accounted
+ * for in the returned count.
  *
  * Does currently not consider references from the LRU cache. If the folio
  * was isolated from the LRU (which is the case during migration or split),
@@ -3345,7 +3356,7 @@ static inline int folio_expected_unmapped_ref_count(const struct folio *folio)
  */
 static inline int folio_expected_ref_count(const struct folio *folio)
 {
-	/* One reference per page table mapping. */
+	/* One reference per rmap-tracked page table mapping. */
 	return folio_expected_unmapped_ref_count(folio) + folio_mapcount(folio);
 }
 
diff --git a/mm/memory.c b/mm/memory.c
index 225e0335685e0..e4ee75f6dd5d8 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1228,7 +1228,8 @@ copy_present_ptes(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma
 			rss[MM_ANONPAGES] += nr;
 			VM_WARN_ON_FOLIO(PageAnonExclusive(page), folio);
 		} else {
-			folio_dup_file_rmap_ptes(folio, page, nr, dst_vma);
+			if (folio_test_rmappable(folio))
+				folio_dup_file_rmap_ptes(folio, page, nr, dst_vma);
 			rss[mm_counter_file(folio)] += nr;
 		}
 		__copy_present_ptes(dst_vma, src_vma, dst_pte, src_pte, pte,
@@ -1254,7 +1255,8 @@ copy_present_ptes(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma
 		rss[MM_ANONPAGES]++;
 		VM_WARN_ON_FOLIO(PageAnonExclusive(page), folio);
 	} else {
-		folio_dup_file_rmap_pte(folio, page, dst_vma);
+		if (folio_test_rmappable(folio))
+			folio_dup_file_rmap_pte(folio, page, dst_vma);
 		rss[mm_counter_file(folio)]++;
 	}
 
@@ -1761,7 +1763,7 @@ static __always_inline void zap_present_folio_ptes(struct mmu_gather *tlb,
 		if (pte_dirty(ptent)) {
 			folio_mark_dirty(folio);
 			if (tlb_can_delay_rmap()) {
-				delay_rmap = true;
+				delay_rmap = folio_test_rmappable(folio);
 				*force_flush = true;
 			}
 		}
@@ -1780,7 +1782,7 @@ static __always_inline void zap_present_folio_ptes(struct mmu_gather *tlb,
 		*any_skipped = zap_install_uffd_wp_if_needed(vma, addr, pte,
 							     nr, details, ptent);
 
-	if (!delay_rmap) {
+	if (!delay_rmap && folio_test_rmappable(folio)) {
 		folio_remove_rmap_ptes(folio, page, nr, vma);
 
 		if (unlikely(folio_mapcount(folio) < 0))
@@ -2548,7 +2550,8 @@ static int insert_page_into_pte_locked(struct vm_area_struct *vma, pte_t *pte,
 			pteval = maybe_mkwrite(pte_mkdirty(pteval), vma);
 		}
 		inc_mm_counter(vma->vm_mm, mm_counter_file(folio));
-		folio_add_file_rmap_pte(folio, page, vma);
+		if (folio_test_rmappable(folio))
+			folio_add_file_rmap_pte(folio, page, vma);
 	}
 	set_pte_at(vma->vm_mm, addr, pte, pteval);
 	return 0;
@@ -4182,7 +4185,7 @@ static vm_fault_t wp_page_copy(struct vm_fault *vmf)
 		BUG_ON(unshare && pte_write(entry));
 		set_pte_at(mm, vmf->address, vmf->pte, entry);
 		update_mmu_cache_range(vmf, vma, vmf->address, vmf->pte, 1);
-		if (old_folio) {
+		if (old_folio && folio_test_rmappable(old_folio)) {
 			/*
 			 * Only after switching the pte to the new page may
 			 * we remove the mapcount here. Otherwise another
@@ -5811,6 +5814,13 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct folio *folio, struct page *pa
 	if (WARN_ON_ONCE(file_folio_not_uptodate(folio)))
 		return VM_FAULT_SIGBUS;
 
+	/*
+	 * Driver faults can return compound pages without rmap support.
+	 * Keep such pages PTE-mapped.
+	 */
+	if (!folio_test_rmappable(folio))
+		return ret;
+
 	/*
 	 * Just backoff if any subpage of a THP is corrupted otherwise
 	 * the corrupted page may mapped by PMD silently to escape the
@@ -5932,7 +5942,7 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 			flush_tlb_page(vma, addr);
 		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
 		folio_add_lru_vma(folio, vma);
-	} else {
+	} else if (folio_test_rmappable(folio)) {
 		folio_add_file_rmap_ptes(folio, page, nr, vma);
 	}
 	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);
diff --git a/mm/mlock.c b/mm/mlock.c
index 44d456de1ab2c..73823be7a5bbf 100644
--- a/mm/mlock.c
+++ b/mm/mlock.c
@@ -398,7 +398,8 @@ static int mlock_pte_range(pmd_t *pmd, unsigned long addr,
 		if (!pte_present(ptent))
 			continue;
 		folio = vm_normal_folio(vma, addr, ptent);
-		if (!folio || folio_is_zone_device(folio))
+		if (!folio || folio_is_zone_device(folio) ||
+		    !folio_test_rmappable(folio))
 			continue;
 
 		step = folio_mlock_step(folio, pte, addr, end);

-- 
2.53.0

