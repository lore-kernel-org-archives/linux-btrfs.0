Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451458;
	b=qsYVCLXeMECBtVLvljv3Xvc2I7iA9e9lVy+LaR3hya2K6/Qc2NEyjHbgIZvkggB6tR6n
	 Xw2I3rmhzfevFWus9oLW+OfVPMoAnxFKz3pCsubA0YfDRS+rsqF29F5EKKh6YJ9BdMRyw
	 KDHNiV0eOQHfaPJvBOcHSs6PcLZsEx1gxsP56zxC16De7ayIntXJMocH+0kBUce6LtlaP
	 5UrFEJwhltDZlvxTIIXjGwgwY+ub3cOi74Hjf+4sT91VVV/9NVjFXiS6xxWXSvr+Plmwr
	 kzHw78b0ZFbBDgDkdyp/MglHHOlttNGHieTUQyjy7uGVxRouVZv7kEKl7ChEtcskucA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451458;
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
	bh=4L825EoDmxEqByTqVwJpGHC/noOXq22AuOJMA040/YE=;
	b=cVo6QuWuPNR2QQjFltXW6v1uW31FzYz5l0CntBlRW6rZr/RLkwwKispBaYfYSOHwu1pW
	 KU4tA+UceDptRLENjrxELSymmha3Bdg92flAKx54ULI2KksBcAFWhKhIqPEYuHrUYkFkb
	 WqxVVChrDGPLhWApIJhy29Ls4vpBoy3gM9MlyVDuf8TSUFR6uHjMUTNmRsXIdsYWvnVgn
	 ECOqrIcI2l/ToZPYtqS2QbM2QbTN9U+l0fyJvHukpoaKRvsXzp+tw2siWE429xi3phcpm
	 L3h28GzflzRKncTcVft+ggFiKBhZbYrsBxBLeSrpzggRap3A9P2nW+T3gu3GalvZaFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JnJj8vRL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.44
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012044.outbound.protection.outlook.com [40.107.209.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7B2606C36B;
	Wed, 16 Dec 2026 20:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC7B2606C36B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JnJj8vRL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z5P0Wlhxc34jiKzpaspwA4+iVays5u0owOXN9j8NOl5Vo6AED2wP1D+GQLL3lXece9BkApaj4oBpDTTcJN2ndgbiNd2HvCF7uivBiHt50DP71FYcy6k+8WEinDwCLCBY+ogE41ONNvMqfxVGhEBoC7H5rI6AbuJrCZ+7BtyZtMvWpFocavRRlRtKFsqzSZ5G5/fWP81um5/SToCKLnqVP2K+/uC3GyHf+OfLcvvcI+BlrhvyleBemn2bOvzPNH46StrQHy7invq2B589HN1PWI2d5tHeYQwk0iOklpmD5ak9ye5Q6pc4r6k8KHF92HCcQarWA3hTm4ekIbdGsjzM2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4L825EoDmxEqByTqVwJpGHC/noOXq22AuOJMA040/YE=;
 b=o2ZcA/ZhKMn4dhiP8+ctHJXlRQMrcaj6roJlubaq2GFHJO7tZ92Daez1yILZQU8bhmDzqvkdosMebr3+RjEOobMCpViYIU9Ez4PPU/7sul9LifCIKFBZ2c57h5p2Y4JRGJUrmMOUphTQ9nD9bW6iPjRIUk7kUNCgv5JhugIHPMi/acm4VTjmCCVHkD46aszdVXTWPDYwLquzAKLht9pxV8CIUYSHdwjSCdCeKYljAs3fkhuijeMRLJXpXaGHTLVa2kbZ2aNdKWT2vP1QMxqnvrmqx4LzMUhw/3JP2qjejWhC1ot8y78CgkFT+tEbJIi3+XOLXPAJhZpJy/VfQ+MGCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4L825EoDmxEqByTqVwJpGHC/noOXq22AuOJMA040/YE=;
 b=JnJj8vRLcfMJrA6f2/VOBvGWbqviRtWfgS45mgGdSXRN/jHADHJP0bDoqQZgnvCtr2o+AmNw9z0W6UPTaUcoXTzdT2CHSIuSPHtC+WC/vGpnmVA0zOYg4SQtITzk1sf32uaCawJr0i9/3S0QdmEZ5iOtUjd9HG2KU1K+S8/K098IuBlzg6stZwNUnXOBcKfG/LG0tOTBcVGw2HtWZERjRaCNu9VwEQPXWwqu54FzoLwnBZeIGIM+XX8tV9kq95rNoSgjUB9ruxYpXn1HJAI+wOp1N2fZ4ZomhERw1sPnPdWhtdy69SRAko0ehrWBLuQ7rS+uAIRLYA43dvhY6+Qcrw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:44 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:44 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:12 -0500
Subject: [PATCH for 7.6 21/26] sh/mm: use folio_maybe_mapped() in aliasing
 D-cache helpers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-21-ee31b3b253a3@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Yoshinori Sato <ysato@users.sourceforge.jp>, 
 Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQZPR01CA0165.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:8c::16) To DS7PR12MB8371.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: cda1cd4f-43c6-40c3-c94c-08df5bafb02f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|22082099003|18002099003|261022113327099003|261021133027099003|261026130827099003|261021121427099003|261026121527099003|261022105027099003|261022115727099003|261021123027099003|261026140227099003|261028144727099003|261022075727099003|261026135527099003|261021130227099003|261021135927099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XMviWH/HBGcVtEa7ci1VYxJh+/Rsr668IHtxowVtW3Q+jKXGRgtZ69lWA66Eyew4qC68WGpTHs3B/G15PnlCDq88PjigM5y1ebL3wooRsMfAPJ1ON+zMGQZEbOTbknbc403VzT5THi08EIUZlttQ9Yq7wq9X6fCvekfl7jfXs/CagunIsLepVX+2dRKw/2KPpJoTKNxdDhBJU2wAdsHTTB2/7uwA4mmjmQ3mlX2fdy2w+/zx7r/sBTHM91+D5++LSgjbUg93vgfubP04NfHkE+3pgldbx9cQ78NU2e0KknTRLgZyTTzicFOxmmHSX/MQDA/2QPoRZr4C5lNcCB2tDWGYuUVME1RVOAU/papU668XTATtYu/i226p/sSM5cOdlbnO0V5UI3D5CY2+wJTflW89LjwprycRDDLP1oNks4Y2wfFUpnjvW/TN08TMafcLJmjpBi4kO0wA8+0ud5oUur0NW0a+SoDHGb3XMBSyIbJF8juAWJcP44p6izoWdqjjtWueX091WJU7ENz2LdRfvPxqhgXQJFGROJPrmCm8kVv3E0VPyvq/TWjFsuUoLQPTBEi4VyTDLBvjEB858dNW4DwOHNpMcmJ9VpmEVqNfJiJIdwDW71llcRQ1BfSl9fMGsL2j43M+lFNHE50Za+nZJcRRqxHttupAxczKmoOnow4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(22082099003)(18002099003)(261022113327099003)(261021133027099003)(261026130827099003)(261021121427099003)(261026121527099003)(261022105027099003)(261022115727099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261026135527099003)(261021130227099003)(261021135927099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Mmh3eEtxM0xLWWFWYnNRVXJZdG5USy9PdnZPU01SM1YwQTlZODFIMEN2Rm93?=
 =?utf-8?B?Yy8vMXhDL2UwbzRrckdnRUtGYWNQVW9lVDhhdmkwMUlkZlpkdFFRenBZMm55?=
 =?utf-8?B?d0xBaG82aE9ZWWgza1ArcXMxTEd0bllla0pKOHVsMVpTWjUrYUpZc0NIMFdH?=
 =?utf-8?B?YzYxUnFxSzFjNldYZ0tNdHZnaGdncHUxZkREZk1VUWVyZ2tTZTYzSndHZ3FP?=
 =?utf-8?B?NVVTK0pIQ2tjTmc0SzlvcGtGdTFnRzYzaHlDR3RhcGg2clNaVW9GYWJKdmFa?=
 =?utf-8?B?NWc0bTBVZ2I1dDFCU0RQblNXZThtRVFFdXRQNmo3a3FLUlBiOEd5eHFMalZa?=
 =?utf-8?B?RTlkZlhqdGQ3L1cxMlozdEY4RXAwQ3dTYW0yN0EyQTA1NjVJRk1RcVZubm9V?=
 =?utf-8?B?YU5ZSktnTlhDejhqd2s5SVk1aWRDSnI3MnpHeTRUQ3B3WDlwL1BnWm8wMmRs?=
 =?utf-8?B?MGJodWV1NUFTOXRNcEdpS0FDV2cvbUJ0dWlQZDJ4aGtEYkVkczMzT1JQU0JS?=
 =?utf-8?B?YTJPczdCd2U4UDJiVmdtZURaRUhYb252OERRNkZMNEpGdlJrUHhWa3dNZHA2?=
 =?utf-8?B?dk1BR1NYSHg0dHNkREs0NjhsRExpSU5zVDNzSS9OeVpvRnovTnQ3dVFhSXNK?=
 =?utf-8?B?MjZYZG16cFFLd1p2aU03TVIzUHp5ZjhERUJrUmEvMHJQN0k1Tjg3MlBtZlFl?=
 =?utf-8?B?ZTFicnEzWmRnQkNVd0EyeS80RllmMW8veVJRdWVXYnB2V0tUMWVBRUhKanZ1?=
 =?utf-8?B?OTIyVFhvMHE1aVVRaWFESHhxRERyUGI2TURHOXZxUldTMWJpYWZTK3dVbFJO?=
 =?utf-8?B?ZVBpUE9UN1JKTUtsMDVvUFVQeXhqYWNvTUFOZG5pOEpGZG9UdDNNdWRMcVc2?=
 =?utf-8?B?YUlYT0xjMjNtQmpjbmlaYjZLK3FIamNpak1XTVhrS1ZPYlh6ZnNCRHNSY0tS?=
 =?utf-8?B?MUtBRm1Ha2ZpVk9mdGhEVDlBL0hsSU1JallPVjNwT2ZHbGNuRytiVGdpaHE2?=
 =?utf-8?B?U2VpS3JKZkVhUk5rODVRLy9qSHF4bVEvTS9nck00OUZkT2VjcHhUZk9HZEJJ?=
 =?utf-8?B?WnJUcnMzQkFBMmY3QmZ0bnhGMm1mOEdybUhTY09UdEhnSm5PQnZkQ1JMaVNT?=
 =?utf-8?B?OFpGRUxGQkxoL3ZtQWVUdkk1SSt6aGJwTzNydHUzVDZVMVZ2WDF2SGhSWE5Q?=
 =?utf-8?B?c2tabnlaQzFOMmxSdmFiVU1nVXFseXl0VlRPMXNUc0VRU2V2L2VkdlVQSHdQ?=
 =?utf-8?B?OHQwd0REd0pmbU13cExiVmNCenNWZHRHclVJNEtPTnljY3REVGNPOHVOMmE3?=
 =?utf-8?B?bEl0YjhQRCtNMFZaZ0dUUDhuZkRaTzRpb1NxbWdLQUNNUEV3QVhnZVpGZEVx?=
 =?utf-8?B?blJZWWNCNWJXVUJDbWdKNGpWN2xBakdlM2VFMG4rY2FBdEZEN0tta1Q4SElK?=
 =?utf-8?B?NDVoNjE4OFdRSEt6WURFNVR1L1JGczRueWFOSzRDMjZDRE1NSzJnNExod3FC?=
 =?utf-8?B?aUVQM0lHWnJjMkcvV3ZBeUhPeXJ0YWtjM3NtcEJka0swSndSeU9CTjhlci9y?=
 =?utf-8?B?dmlmY0h4YlVHOUlENFZIQzR2RDFIUWlSWXY2VzJvbkd2aXJTbThhaHNITm5v?=
 =?utf-8?B?a3h5QjFRbkVQaGZNd25hTlBFM004VUpkSTNzY1V6WERvZnByS2JhRnBXcFpT?=
 =?utf-8?B?L2xIUGY0OWJUUFkwc3Q3VFk2YjFlWFhkTVFWUElyeCtEcGY3WWQ0NHUzUUVW?=
 =?utf-8?B?YXM5dktJemNBWTlRQ1gyd0FOd0ovdTdUcEpJdXpXUHhqNzJiN3JsN2RwNFhZ?=
 =?utf-8?B?MzhOd0hFTmRUQjRZNUVha1N1ZWtxNlBGWWNDK2Iwd3R5Nk5VMmxnTlc4dXhD?=
 =?utf-8?B?em5HV2Roa1FUQlRpeG1qcVhyTUVPRXc2dkpXN2dUb2h0Y0VJTEdPM3dzK2g1?=
 =?utf-8?B?YWU0Z3VONTM2SmF1VG02NXkwZ1ZLZ3dvYnk3aW4xa3c3K2xpdGRHZE1oemsx?=
 =?utf-8?B?ZjVrN0Rmc0FRL1cxV0NVOG5wcVB0RmNDamhFa2FrUE9qTGZaeTFYc3hwdEhu?=
 =?utf-8?B?Sk1jTXV2UEs0UVFHL0REeFA2bDMyRXlIRUdhZ0VobVdIMkZOVkF6MzdIRkhu?=
 =?utf-8?B?Y2FFYUNvcEtsdjRzY0dzOU9mKzlBWXhsOGVBZGVyZ3lSODNldC9VemFyMytt?=
 =?utf-8?B?b01ndHhwNUFaQnY3Tk11RmJMR2JyYW9qZlB2SkZCZTZrNWlnZ2FiVW9Md1Fy?=
 =?utf-8?B?UzlXM3JHbHVEbXRnekJ5N3JpcjhXWDh3eFFaRlh6cUszVTNjcExsZ3RUblVh?=
 =?utf-8?Q?ek9vQjpeK+ysl7SXM+?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cda1cd4f-43c6-40c3-c94c-08df5bafb02f
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:44.4856
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D/8cPiEXDl5xy+EzHuI8+mQGp6GzZ0sjFfjZ4aAKGNePDW0alfuDHoeW6t0SaNj6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859

Upcoming changes will skip rmap operations for user-mapped pages without
PG_folio, leaving their mapcount at 0. On SH CPUs with aliasing
D-caches, helpers that check folio_mapped() to choose kmap_coherent()
would treat such user-mapped pages as unmapped and could read stale data
through the kernel alias.

Switch the SH aliasing D-cache helpers to folio_maybe_mapped().

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Yoshinori Sato <ysato@users.sourceforge.jp>
To: Rich Felker <dalias@libc.org>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: linux-sh@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
 arch/sh/mm/cache-sh4.c | 2 +-
 arch/sh/mm/cache.c     | 9 +++++----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/arch/sh/mm/cache-sh4.c b/arch/sh/mm/cache-sh4.c
index 8bc9ce541c141..71e7bfd150e30 100644
--- a/arch/sh/mm/cache-sh4.c
+++ b/arch/sh/mm/cache-sh4.c
@@ -248,7 +248,7 @@ static void sh4_flush_cache_page(void *args)
 		 */
 		map_coherent = (current_cpu_data.dcache.n_aliases &&
 			test_bit(PG_dcache_clean, folio_flags(folio, 0)) &&
-			folio_mapped(folio));
+			folio_maybe_mapped(folio));
 		if (map_coherent)
 			vaddr = kmap_coherent(page, address);
 		else
diff --git a/arch/sh/mm/cache.c b/arch/sh/mm/cache.c
index c3f028bed0497..411a3b47b9d66 100644
--- a/arch/sh/mm/cache.c
+++ b/arch/sh/mm/cache.c
@@ -63,7 +63,7 @@ void copy_to_user_page(struct vm_area_struct *vma, struct page *page,
 {
 	struct folio *folio = page_folio(page);
 
-	if (boot_cpu_data.dcache.n_aliases && folio_mapped(folio) &&
+	if (boot_cpu_data.dcache.n_aliases && folio_maybe_mapped(folio) &&
 	    test_bit(PG_dcache_clean, &folio->flags.f)) {
 		void *vto = kmap_coherent(page, vaddr) + (vaddr & ~PAGE_MASK);
 		memcpy(vto, src, len);
@@ -84,7 +84,7 @@ void copy_from_user_page(struct vm_area_struct *vma, struct page *page,
 {
 	struct folio *folio = page_folio(page);
 
-	if (boot_cpu_data.dcache.n_aliases && folio_mapped(folio) &&
+	if (boot_cpu_data.dcache.n_aliases && folio_maybe_mapped(folio) &&
 	    test_bit(PG_dcache_clean, &folio->flags.f)) {
 		void *vfrom = kmap_coherent(page, vaddr) + (vaddr & ~PAGE_MASK);
 		memcpy(dst, vfrom, len);
@@ -104,7 +104,7 @@ void copy_user_highpage(struct page *to, struct page *from,
 
 	vto = kmap_atomic(to);
 
-	if (boot_cpu_data.dcache.n_aliases && folio_mapped(src) &&
+	if (boot_cpu_data.dcache.n_aliases && folio_maybe_mapped(src) &&
 	    test_bit(PG_dcache_clean, &src->flags.f)) {
 		vfrom = kmap_coherent(from, vaddr);
 		copy_page(vto, vfrom);
@@ -161,7 +161,8 @@ void __flush_anon_page(struct page *page, unsigned long vmaddr)
 	unsigned long addr = (unsigned long) page_address(page);
 
 	if (pages_do_alias(addr, vmaddr)) {
-		if (boot_cpu_data.dcache.n_aliases && folio_mapped(folio) &&
+		if (boot_cpu_data.dcache.n_aliases &&
+		    folio_maybe_mapped(folio) &&
 		    test_bit(PG_dcache_clean, &folio->flags.f)) {
 			void *kaddr;
 

-- 
2.53.0

