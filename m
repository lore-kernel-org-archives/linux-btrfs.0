Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451453;
	b=Ib9+QfwMYxyRFFEogw3QLpIS+ccSwVAjL/cubwXM8IuAPObuW0tj2Gc2Hk8lbpOGAfmG
	 zJTWEW2N14KvsyCLN4iShM3sMS3wkHo4ke+jtphbVV2kpkuMnpp4yn3nKqv/sPp0K5FLU
	 Rgodvwp1of1FslnfmIfTDarvvI7FqvzAJO5dbtfus5aVzOoW6J7OmIS0qS/wDmdDdQEAW
	 R0PGq84x4yd+5yc8+TsJ5Ad4sU422Xl2tGMoQh/p+8E0XXaC8oR3ivyMKGpszN8Acv/6/
	 AOQBTKcAWSA+8b1MLapFetQuc4Y3/62cEbIv4NLzcEybAnazFf0DGgXX2dhAKiboZEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451453;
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
	bh=Mb7joNneAMAHLVPGIbyxxA7DHK7JUV2eq99JGYbUblY=;
	b=AV6oflno0VgNko9qacrREXfJFFwwU8HdK0HXB2V5uB6bpMeWwNUl83ezGcWQ5hUvWsk5
	 cJAghtcPvOONWQlIiFr9g67axDFCfUk+zd7RkukQuLNL4vlqxdN+KIZkWMAoG97Qg3pvj
	 i7NP/rDI+CnGz6ME2oW95hai9QmgJ9CKzl3R5fJQ8QM/34jUc7PqgD46WpUqzs+RWE6v1
	 0E1OidX6nQE7cEtTNnrHFBUBflBfO906/Scqrb37WpK3AHCd2vwTEsdgV511lkaxzsk2/
	 zpWvNV8MZqyu8rOARTB5R8wBB/TlT0cqZc7kQ4rGYsMcvBCfyQAvyZVUvLRZtmgiGww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qfrWADTG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.44
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012044.outbound.protection.outlook.com [40.107.209.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C88606A333;
	Wed, 16 Dec 2026 20:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C88606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qfrWADTG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xhV1REVmpeb5Xcuxy8elh1s7GF6Pfrns33prXTytIhqa54dGBFEH1V5Ii+TjnyUm2THqlHzsnhaNsaAzUc9A/qRnoTqOcNVbY88kQDZg6mfcNg7me8I6Je3e5rq/Ga/CcNZIwpsPU4Qs09+liOX6t0bi+4o8NTljL5qwTJkyfq8KSEaReCH0HtSy0Vjqp1Z5v38yegRdezdNfYc08KhkT1h8xcvziJbF+yhwX0gXHFojjHIlzWSX1O+W2wgWIkxlQ/G24p23KLHZJsy401yDzRwKUUqHZBecjppg+RShxWqInepfzE08Cu8wJi16VhiGawSUXTVKc/6wUFEiC6BzKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mb7joNneAMAHLVPGIbyxxA7DHK7JUV2eq99JGYbUblY=;
 b=fuiE4FTztAym3WBTRkhrnrt9r+H1h1K2lxNNkm1vAu87gkG2idyqKPtEmcFb9mmmVZl+i34zN/QHi6dzl/JMgDU4retmc56OsRu/2q07X2XY5JUp2g6PZ07tp0epd3Cvx0emTyyWbbn/+J8zcxTu+08dDaH5GOo0OYQQ8UvkcwRVC6GRMHGPw/hSICP8X/o00df82F1R9+7p37zhtnIyosTxSpO+iGFsSWGn71IZ5VXfGPISzcyzpL3vmD1c6G+DZWLFTAsqTNU3nGSN258eFLJDmHih8Rdlqfab9iw8nzGyawcQgu6PnvuuEASUe8OAx6LBhQ+YGMPahoB6gzf/uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mb7joNneAMAHLVPGIbyxxA7DHK7JUV2eq99JGYbUblY=;
 b=qfrWADTGI66eH78sfarT1spYtlviMbvE4x8N5NRW/ow8fX7uQibtOuri6X0JxVCInqNcMrquvflsGTkCNr4t/8zEycFn2i7fm9z0H9kWLieUM4lkGzzLAnrn1JyMKFhQj+kks3lJXRvU17JS2ren3T9Erbo5cWhxBO9ht6z30jK26pYeBZD5QAC+ClvsziYYQ+n/nrgyORM7dk2CE9j8PjyFf0y3JKLgNNWzJenIUyOTZrfg5RcGFn9nRQIr5VU55X8RV3wQX2Hi3NzIWNV6b4jt8RWHQUnPSwnOCCLU4YRNgyGbk5/4ExAYMAdfDcTIxsSIUqB5kVkV5dTdJRDfmw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:43 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:43 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:11 -0500
Subject: [PATCH for 7.6 20/26] mips/mm: use folio_maybe_mapped() in
 aliasing D-cache helpers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-20-ee31b3b253a3@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQZPR01CA0065.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:88::20) To DS7PR12MB8371.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 6ba821d3-ea40-4546-4708-08df5bafaf3a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261022113327099003|261021133027099003|261026130827099003|261021121427099003|261026121527099003|261022105027099003|261022115727099003|261021123027099003|261026140227099003|261028144727099003|261022075727099003|261026135527099003|261021130227099003|261021135927099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	hREtQjJ2bmI+Qb74k0i3IGrLuOk5g6adJEDXC64LK+KDw06nWxQS/hbZwKOtwtkkrG9bYgbMutfGyagVN1Xvt81w3lNpZRf6Ms1gzxl4QIySpTZm4CNbzyn8GRm8XVRNXYOhtg4bgz1ENN2VKRnhmsBewKs8ettlEcH0wLGO5g2T14tkBhUMfQfA9Pdc00Pa2lpr+doWS9yahhYVgxsWQ6mpVpdFS5E5AYmYD+y/n19jAoi20M6U9gb/JHOzWFKlDrErEJA6lZ7b7BV16pA3n1CI8pdzDlyuFezlIHevLgKMmxR/bbq2VogSan/oFaz37x5OKTNCdpLrCxGirW8h41F84IyIJ0dHVXYMQShIIah04WoOSUKT01noLMwQUke4BQo+DMFIXaaTT1FWJ1sLeUpnrZ7uNYDYZ9/VsZf1xyeSOwU2WOf7bAm74IfYrFc5BsJuYRVXwdWuSRR1RRjV4akMHpMCs50cJ4hWEYot6Uz+yvPnQ0vFXXMA+aCvh8ZCz3ukGv9X8eakr2s7TbKddlwVXNzQP15v5IKvBsbn3tjrfjaKudLa27YQELs8vp5Ubb1A0AzAzbJ6KmVXjEgtK60cBF5BmdjK8YQ9Ns9Ul/n8ZYRJr9q61KY+AQALYVLtj+gmlnSZ5KRBIPXyi+qc2B0qNqeNXBpJmT0dUAXN8wI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261022113327099003)(261021133027099003)(261026130827099003)(261021121427099003)(261026121527099003)(261022105027099003)(261022115727099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261026135527099003)(261021130227099003)(261021135927099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cHNLL3hBbWdCUDgzOUtvMjVHVWxJSlBHL2x5YnZ4ZTR4ZWFNb1I2dnBjZ1hj?=
 =?utf-8?B?czU5R3NGVkk1ak1FU1JIUFAvWjhhcGFiYmhqQ3pOK0QzWWNSOUhTbENFNUhK?=
 =?utf-8?B?dHJYcmMway83ZXBXZzZ4bk41MytxQTZxT3BRRkFkK2NmOUZjTGptNDA4eXZU?=
 =?utf-8?B?bFFwd2o5UlRIakJCSkpsSUdENFNWS0o2a2wvMnRFTHVSdmRyUzVCOGhaNkhL?=
 =?utf-8?B?QzY0UUtFVCt1U01IcFkzMjZDTDNmTEdGd2pWUTF3N3ZFU2x0ZHFpNlhra0No?=
 =?utf-8?B?bWtjaDZTWjNSaDFEc2RsODVjWThHUHVXbmdjS1hWTzJlTU5YSHBmNTZGbVYy?=
 =?utf-8?B?QW1lOUcvbGJFU3doY1lFK2NrSjhmSFpIK3U1TTZpbnFuc1lvQ2FCL2x3WFFR?=
 =?utf-8?B?TWpGZ1MvdW15cXlheWhUV1Exc0MxNXo5cVQzeXlSWWw0TXZEblgxLzJiYkYy?=
 =?utf-8?B?aHF2NFNSK1ovLzIrU2o1aE9xenJsd0hBL2N0ZzZ6LzNMcXFJbk1iZERZQUgv?=
 =?utf-8?B?TUs2ZFNpWlVaK0JlYnlKNGR5VGtocXA4SVhKcmhFZWNhcUNMdXp0bm44d2VZ?=
 =?utf-8?B?aTZUcjZRMnhISTdaT0p0SHd0UVB0SHFlaFNiU3M4UldoV1pDMDlzbWcxYkVQ?=
 =?utf-8?B?MnN1TUgzREUrUjhHVTcwZU1nZUo4ejhvWmhQS21QRk1qOUt5eHUrdXlNcUN3?=
 =?utf-8?B?d1hORkthTjlmQVpNdXh6QzAwajZxWkdIaEpDQXZOUTVpeTFpenhOT2F2dSsr?=
 =?utf-8?B?WE9PWGc0cFN6M1creUcrL29BUVF4MFFaYVhtbTdOcmNLS3U1Q1pCckFUOWFn?=
 =?utf-8?B?NGJUTWJjdzdPYjd5NnlVWXhoT0ZNVnRNdDJKL0xuUUMwTVR2QlB5aEVrZUtv?=
 =?utf-8?B?LzRtYkovWHA3M1pwSklsNjZzVGx4R3Vqdng1eitycjlJWjgrbjhzNFZFVmlD?=
 =?utf-8?B?S2E5cmsxd0F2aytVWkhoSG5YdWNpT3loblNJWlpvbGt2aDNYUXJUMGpFQzA5?=
 =?utf-8?B?ejZnakFnQ3ZoaTRTbm1rQ3Q0SE5xV25ITFF0b29pVGdRMkE2aHd3WUhLN21M?=
 =?utf-8?B?bzRDL3krR0prSGlPWWhCTFRMeTBXSExvMjg3cWRqUTljQkVCaDZPOUtmemY4?=
 =?utf-8?B?cHU1QkJzSUc4dG9ZMngzWWl3QUY0UC9NWnN1NmdUM3MvNm9DUjR5ZnlsT0pp?=
 =?utf-8?B?Qk04MzhweHd1MFJ6cUhwSGRyeHBVMXpydFJlU091am81dXJLSjBYeVM1Mk54?=
 =?utf-8?B?eWd3WkVuZE9hTTg4ZUk2N25zWjN0bFBsNTZUbXoyWE00MmtzUnVvN3A2dWsy?=
 =?utf-8?B?Q1NpeWlkWGYxbklMS09acCtsaVpLbnkva0FRVyt5UEVzOVV6ZUpMbmViaTNM?=
 =?utf-8?B?RjQ3QS9YMjZtZk45ZU9PRDEzSUI4NkJlUHlzMjFud2xPSUowUzkrNG9tcmJs?=
 =?utf-8?B?VUhtZVk5ZjlzZ2NFZklVN3RmYlRZN2l2NUNiOVoxYW1xVXFKbXdITmwxenZN?=
 =?utf-8?B?YituYXQwQUxtc1pHcU56TlV4Ni9UbERiVzJOVXpBTE15YTVBNTV3K0dQaEtz?=
 =?utf-8?B?ODBmSGhSVU1aUU80MXBkZEt6d2t2OUR2SW5HTmoySjJuNmhOTFRDNVR4V3hw?=
 =?utf-8?B?SUxiSTcxMUhSOG5jbmJWRW1VRDgxT0MvdmVFVnhjRDRmbnNGbm5IWERJQkhC?=
 =?utf-8?B?bGFwY3dwOUk0ZkxFSmZEZ3lRSW5VL0h4bUkyWmtDaE5wRjdVd3ZQMncwa2RH?=
 =?utf-8?B?SU8wbXpxMFFNK2tDbGZuSVJ1cDBsZDVYcUI1QXhwMFlPdVBYNUtwQk5WQ01z?=
 =?utf-8?B?THplU0gvRGpTVXhYaHNad0tXUlZVSnpqUmVCUEJHOFdSejRBQ0RaTVA5Slp2?=
 =?utf-8?B?b25haVBRaC9qUVp5NzRuaWNveFdYbG9XcEdrSi9XVSsrU3VKa2lOUDdqVGNV?=
 =?utf-8?B?L3F6TTJZZGI4R3VacFhKS2tVUDF5TnRHSGhQVXhjakpkaXFSZWNYSldNc1d6?=
 =?utf-8?B?eXRMRk85RUt1bEJ6SGNuRksybGxKZHkxYkZJWTY5VlZ1NVZUZkxxUllVV1NX?=
 =?utf-8?B?QnhJTnhRZlpUMGNPODljUlFyY2JzZENYazl2cnp2dnh1N3lnWGJickpOTGdq?=
 =?utf-8?B?am1yOUJTV0pyODQ5eU5MeDZ0Z3FHRDNNZ2pvT1hFbWdNZFBrV1J0bk5hczdz?=
 =?utf-8?B?TDAwVTVPYkd4S0ZnMitRVlN0Nk1zc0xsNW1aNjBPV1ZsWm9GTm0wZXpGVVQy?=
 =?utf-8?B?aHNFK1VpLzhQd2lOTGJpM2ZNNXg4UFhBSjlHNDUrZWZSRGNnSW9PTGhZNVov?=
 =?utf-8?Q?WTxxtptESjbKTlAvT9?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ba821d3-ea40-4546-4708-08df5bafaf3a
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:42.9173
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HUshSJTRWhQ0HccXaBDjsBsbllggwkcdzC7tuF1As4JcB2SxG93MqGJRb51gJnPU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859

Upcoming changes will skip rmap operations for user-mapped pages without
PG_folio, leaving their mapcount at 0. On MIPS CPUs with aliasing
D-caches, helpers that check folio_mapped() to choose kmap_coherent()
would treat such user-mapped pages as unmapped and could read stale data
through the kernel alias.

Switch the MIPS aliasing D-cache helpers to folio_maybe_mapped().

In copy_user_highpage(), also flush the kernel alias via
flush_dcache_page() before kmap_atomic(to) for untracked non-zero source
pages with !folio_test_dcache_dirty(): because PG_dcache_dirty starts
clear on fresh driver pages written via the kernel alias, a first-fault
CoW before any user mapping could otherwise read stale data through
kmap_coherent().

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
 arch/mips/mm/c-r4k.c |  2 +-
 arch/mips/mm/cache.c |  3 ++-
 arch/mips/mm/init.c  | 16 +++++++++++++---
 3 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/arch/mips/mm/c-r4k.c b/arch/mips/mm/c-r4k.c
index d8aadd3dc057e..6eca9260bf4b8 100644
--- a/arch/mips/mm/c-r4k.c
+++ b/arch/mips/mm/c-r4k.c
@@ -574,7 +574,7 @@ static inline void local_r4k_flush_cache_page(void *args)
 		 * another ASID than the current one.
 		 */
 		map_coherent = (cpu_has_dc_aliases &&
-				folio_mapped(folio) &&
+				folio_maybe_mapped(folio) &&
 				!folio_test_dcache_dirty(folio));
 		if (map_coherent)
 			vaddr = kmap_coherent(page, addr);
diff --git a/arch/mips/mm/cache.c b/arch/mips/mm/cache.c
index ad9b0430a28e2..ec0d4a0aca1bd 100644
--- a/arch/mips/mm/cache.c
+++ b/arch/mips/mm/cache.c
@@ -130,7 +130,8 @@ void __flush_anon_page(struct page *page, unsigned long vmaddr)
 	struct folio *folio = page_folio(page);
 
 	if (pages_do_alias(addr, vmaddr)) {
-		if (folio_mapped(folio) && !folio_test_dcache_dirty(folio)) {
+		if (folio_maybe_mapped(folio) &&
+		    !folio_test_dcache_dirty(folio)) {
 			void *kaddr;
 
 			kaddr = kmap_coherent(page, vmaddr);
diff --git a/arch/mips/mm/init.c b/arch/mips/mm/init.c
index 352718e43f697..6fe5f893cd96c 100644
--- a/arch/mips/mm/init.c
+++ b/arch/mips/mm/init.c
@@ -163,9 +163,19 @@ void copy_user_highpage(struct page *to, struct page *from,
 	struct folio *src = page_folio(from);
 	void *vfrom, *vto;
 
+	/*
+	 * Untracked pages may have been written via their kernel alias and
+	 * never mapped into userspace; flush the kernel alias before reading
+	 * through kmap_coherent().
+	 */
+	if (cpu_has_dc_aliases && !folio_test_rmappable(src) &&
+	    !folio_test_hugetlb(src) && !folio_test_dcache_dirty(src) &&
+	    !is_zero_pfn(page_to_pfn(from)))
+		flush_dcache_page(from);
+
 	vto = kmap_atomic(to);
 	if (cpu_has_dc_aliases &&
-	    folio_mapped(src) && !folio_test_dcache_dirty(src)) {
+	    folio_maybe_mapped(src) && !folio_test_dcache_dirty(src)) {
 		vfrom = kmap_coherent(from, vaddr);
 		copy_page(vto, vfrom);
 		kunmap_coherent();
@@ -189,7 +199,7 @@ void copy_to_user_page(struct vm_area_struct *vma,
 	struct folio *folio = page_folio(page);
 
 	if (cpu_has_dc_aliases &&
-	    folio_mapped(folio) && !folio_test_dcache_dirty(folio)) {
+	    folio_maybe_mapped(folio) && !folio_test_dcache_dirty(folio)) {
 		void *vto = kmap_coherent(page, vaddr) + (vaddr & ~PAGE_MASK);
 		memcpy(vto, src, len);
 		kunmap_coherent();
@@ -209,7 +219,7 @@ void copy_from_user_page(struct vm_area_struct *vma,
 	struct folio *folio = page_folio(page);
 
 	if (cpu_has_dc_aliases &&
-	    folio_mapped(folio) && !folio_test_dcache_dirty(folio)) {
+	    folio_maybe_mapped(folio) && !folio_test_dcache_dirty(folio)) {
 		void *vfrom = kmap_coherent(page, vaddr) + (vaddr & ~PAGE_MASK);
 		memcpy(dst, vfrom, len);
 		kunmap_coherent();

-- 
2.53.0

