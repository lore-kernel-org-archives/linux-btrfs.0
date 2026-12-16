Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451424;
	b=NaOe7V5+eO1FIXeFoXBRg6mxAUipjw/BL3jBgoGa/UHnYogKwlOLFHcB/yR4Y/uq6Wqv
	 XQQAy8Z5GEgSwkw4S3ldRZrKJ8qOIoJ7993rvvhObEIKoH6ahEriPUtVVC0CA2EYw1o31
	 B8Go+qhLGjFtQWP1VqXYmQVhzsblrySXyPbAlY8hLyoos4wM9JbYC2oJVCkSTLb39SG2D
	 EA/0GfPw0Sd8L7xF5NPEY9b/TNq9oblDRAk6WpmIezC/yxkG0CBNyYzIw479ctXqV/SbZ
	 TFdHoZs2bXs28IXhVlLT1sAL8iQoOq1y8Z3SXLCB2ajXGrj93a0udiP0fK2NkZAAb1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451424;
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
	bh=yfvG4mqtUzghZT3a5cxIBkuEXYduo3hf6Q8O7DtNT7U=;
	b=OIKkXzSUIUQQXZx6og8i4/4KNI8BhgH7/EYZW2ZZFqrvysrrQ8x0NdjLhhqE3U+Rt8iL
	 bh9rec//i4p8SOrIzU2evARN/uMq+1WJXxQzb3AAhWlmu6Q7VsSCrmmImkSPQZVVVEtMd
	 3jus1ND7/PI5/+jAnCR3/67Mw7oGTcdWK6jP79rhKzw7YZhts6k4tFxxQmcrtUSaxfXYQ
	 ViqzYzIqtCHw5+fTh8rsEYP95f3/C1LP5pJUT8UHBJBp7fx0Udkj4KY1QmfXoSiO3oRHM
	 u1zgOACBXT+e6VtZtl8I1zF4ImzZS9SJZIigWSFLTUGH76HS+UZz2Qv/OgxURcnxhpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WMLDQcOS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.19
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012019.outbound.protection.outlook.com [52.101.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89C960A3808;
	Wed, 16 Dec 2026 20:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89C960A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WMLDQcOS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MBGsZ3VvtwUvjfCzy9WdzQ+EXv6qr5pMS2lXzbwL+KC3QWcRXIoq7bOYhO2QtRta7SNAcUqVLlyZHg9wjUo8jpdbQOWG4TFkv9DF1TmYQZbvkYNb4wAD94q4Zbg0GpKYbZ/LRl7coiQ0+mpAHtBPih7+Oug0Nfim0by15JHufSZF613yx73ce8bqB2SvlPLDH7FBAZB8+XXfxDzxUZ6B0r5l79TRJpcg59wllV07ELTLZ+tc8+oYTKzBrkNXOli9lPxV+EZpMZ06j3Xm4SX/5I1pSXQuCxxfT2O5cGisK43mDtIXXv3erRHMV8xZil2F2eHmceL54QMuQ2pwpRXBVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yfvG4mqtUzghZT3a5cxIBkuEXYduo3hf6Q8O7DtNT7U=;
 b=A1mg+94XtQ1+4pmHUtKnrS4SMfh7BKJE/yGfpnMhhBicXq7zKhR5H+0hUEkAmeEz72JDh2tu1i30/KvUETYZrhysdMIHVfhP1BpBcMvPnlFsl1Q1w67CB5QyrlJuLEnjpfGjOr2M3/7PNRjkBytSd9pNdj8CFSg6YNza3g4cIF9Y2sbXoFh4kcfw2s4x6n4nUPVMySn+mnU6x+HN9ACQCJ0MTzx2TwHS4YD/+1UpWlSkj7R0OoszRppqEQAZvAmOXAtBpxYY8RrRvA7he4Hyq+gpP2oO2F5lKDDXidKHpJMTMxS+oTvCo8mw9YHQ5laxDF515UCwNr77XtSbK2vqpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yfvG4mqtUzghZT3a5cxIBkuEXYduo3hf6Q8O7DtNT7U=;
 b=WMLDQcOSaCyjHke1YVOdgwgBVKBCm4URiHKMsqXoUOWolmWAlzEhIGNxxGxNYRiy5aouJ8gcN+0fhN1lf+HdOCndbGdF/BjkTF6T3EVApsj5fSfSgyDiokEcW4tf7kQn6Zf0pX9U208qYsHZZOkS6yj1BUVliti/iMwU/CMpCmw/Cvcmeg0KayR99AtxcPxk3eGvZKELk/6C6eoTJgV7a5eXYJYhBCbqVmSusrtenl37TeG2n1GwzfylCmHPcBwtTS2BG/gLvw1xRd761se3bkEl15FAyE6+GMklY/F3B+Hlh5cHD1fMk74AL+WyemOs3CsurG4yIAKDxhDum/drOA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:29 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:29 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:04 -0500
Subject: [PATCH for 7.6 13/26] mm: add PG_folio for rmappable folios except
 hugetlb
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-13-ee31b3b253a3@nvidia.com>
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
X-ClientProxiedBy: YQBPR01CA0161.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:7e::17) To DS7PR12MB8371.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 5ce97f09-791d-4630-032f-08df5bafa711
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|6133799003|261009223027099003|22082099003|18002099003|261021121427099003|261026121527099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261021135927099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ywi6XzleH6U8NhaTRRC6uITnveas4zUl4WziZUDaDZsntwpqXtiohUpbupFuAXvDm5M9s6LR+NwOOg+pt14quw29OGUZ9eoOIOBqNbot6vAyd01UXKyEmFSPICtLJKN9NQIMX3hKazgs6h8uDq9B5Ci6xq4slzLTF1o4gDgdghUhQ97eivdXWRcfxUosJN72vb+o53cnQxdxMXyzNjug6zwl73OSFQ0GBndJAAfsKsmxxId9UO4nF3EPc4wq1lHkM34bZFwckffQBEQCX44dH8ZSg+evdhp6X5vaP4LpNimmDd0trL8086h0gIlJPo/sWMAx7TmWhPMuERB01JBw5SLMuIvDQaDnPZX9oVjRT2hQ99ZNm9uxN6jnNsiM9PK98154BP+nKpPczpQlWaXGh1FbSzPyL27/8bQz13PQZBNRLyCl50ffsDYm42g6H/9sVdH6YSwQT9VG2rAttwZbXqLAR5MCnvxVUUVHPjHquZ/xiGl8nlCfSe4YegdS1OWIjfV2vyzQQcmyYCTOxTcpkNh0nZRkrWDOSthudYckot6hYea0oquwhylm7HOLBYWXLwvdAJQ6A1N/WfJR3M2rRq9ZZOAj6Cd8xzk3xnxb2xmn6yyMba5ELNE9m3OzttqWcERx7DGc7buIKwTmW4EMpErInxMa6i17HPlrkvLIJUo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261021135927099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?enFVdkpXZlYxNCtVS2RKdW5rMDBjTm5RTUhoSkR1c3B4ellzYVhockdRS0gy?=
 =?utf-8?B?YzVmQk84UDdoZVBoWGlGem5WZC9TZkNWbDd2dVdSNWw5QktCbEhKY1hhdWt4?=
 =?utf-8?B?dFhMd2tLb0JZdmxCKzFtMkNiTElqR1ZESDR3bTN3UW5QRW9UUHdjRGRmdU9Q?=
 =?utf-8?B?TzA1UGduMlgwZXh1ekxpWm82YmZUMTZlZG9Dc09IYTNybk1lYUZCVU1pb1cv?=
 =?utf-8?B?alVOcFpaZnpvMmFKM2Y0WTVXVEdsK0gxbjFTbVZSM0dnZXN3L3ZVVHFyOFRR?=
 =?utf-8?B?T0pWS3h2K3JQSElrZlVITUV3UGtxYzI2eHdwWGpCa1JhbHlBZ29xUElQMlNp?=
 =?utf-8?B?KzkwVnV0cm9LejZkL2tpd0wzdUhXUThORGVuSnFZNkk2U0VmZVFDUW0wQ2Rj?=
 =?utf-8?B?WlhGMlNVc0lUVDk3ekloN3UwTTZqa2hBdzAyK0xvYlI1YWtDZmNPcmJONTBp?=
 =?utf-8?B?emsxYXpob3kxbDFGOEJiWWlMalBYYktsMHRkM3o5MmFNa1FQKzdWbHR0VmVO?=
 =?utf-8?B?K3A0WDZ1cGJpYW9JNkJ1V0h1ZERPaEtFT3F3Z2p4QnEyYm10RTNvWkdmYVor?=
 =?utf-8?B?a2NTcGRPUUlRRzBOcW5CMldUMjcweE9wb0JsSVRoV1VPV0l6N1B2NGcrUEYv?=
 =?utf-8?B?NktRbjF0L29iRkZ5WExsc3NvRURkczJFVUpJM0YrOFUybU5sWkdmeUhNaGZR?=
 =?utf-8?B?TW9JeW05ajVVaVFJRFpGaDlMcTIybUhmU0ljTm0xNWVORURjTlUyejYreSt1?=
 =?utf-8?B?WnlkUGtoVGdGOVJvSWhya2NTQ1o1N1p6emtScmJPOVliSGNSMkhHQW1UcCth?=
 =?utf-8?B?S3dualFSTDdHVVd4ZmNvNUQ1RlNXOTRGZ3BzTlRzZ2xCYmd1Y0RqVXhiajcr?=
 =?utf-8?B?Vm1lTENVbmIrai9rSmdXSURWdWRpY3hjWVhQUHU1Vmw5YTEyczdnNWJlRFZt?=
 =?utf-8?B?MTNaR1E3eTFPZWZ5SUZNY2poc1FxKzVqVElITm1TRjBaOHZialJvcGlSb01W?=
 =?utf-8?B?Y0tMTlJtVFRRcGVUSXk3U3RmbFRkLytienM4M1ZNcWZCYUFnd01obmtGUmNy?=
 =?utf-8?B?NC85U2tHZlh4dUhIWHZqeWgxaE10cEtQb2VKNk5md0I4YVpoRXE2TU13dC9q?=
 =?utf-8?B?OVlkOE01L3FnWFNjOFM3c0lmZkVpS0Fkd2JDbzJLZFBGYTBENWErbm1IdmI0?=
 =?utf-8?B?YUttSDJsRkZtR21oQUZEeXUzQXdHUm5XTitxeG9VeHU0NlMvZndoNUd6dUdl?=
 =?utf-8?B?NWYzZVNPMmpWN09XWVMxZ1BTaDV2aUlaZ3hpb3NncTM2SDk5cktZZ21pWGFh?=
 =?utf-8?B?Z1cvV0tCT280RTFHVEVTanRBcGY4N1BxNmIySU95MzZLKy90OUNLNGxOdi9a?=
 =?utf-8?B?ME9NNUQ4NzlWT1krSUNWKzE2b1hOb0pYcHFjRVVOcDhsb3lhRkZHZ05VeEMw?=
 =?utf-8?B?TjZXRDdnQlpYVmFqK2Npd3lSMGRXTHY5SjdKZFo0MzNDS1VIQ0ZzRzdhWUZu?=
 =?utf-8?B?Vk5naTE1N1Z1eU1iOEFMTHZTaTkwa3dUaFhPcmtrTm5WaXZtRHRvckpXazdO?=
 =?utf-8?B?WWRpTHZwdGpMRzhkckZqaG9LQ0RHS2t1dUJWYmI0OGQ1ZFFweVVsWVEyZ1N1?=
 =?utf-8?B?K0swWTh5cHpUcGxRT3AvaUpBakdmbWttaUFjNisxK0d6SWRZeVY3ZFpZdlRE?=
 =?utf-8?B?RDlRQXY3K1dQVUFqVU4raUlXZnNRT1ZxdytFSFE5aXhzMjQrN2JTODBRc1F0?=
 =?utf-8?B?UTE2WVpLYUNEK29tRHRYYTRzamVUTlVYZ256L2ZNSGdDY3F4NlZaZnQ0V2tF?=
 =?utf-8?B?V0Y1dUt6dXo4blRDMDgvUzZiNkFnNEpoWjFqd3orVUs5NEE0a3B3R2VzYmJh?=
 =?utf-8?B?THMyRk1rY2pHN05sc0JXbEN6aDlPaXBFY1pGbHgwWnZTMVhnZHZQeTVtejJP?=
 =?utf-8?B?YWZSVUk4NWtlNnovdGtNK2VSR2xZMXIwWFR5Y21SdENFeCt0NzBtRzUxL2I2?=
 =?utf-8?B?M0hwT2JuM3l4WG5zb2VGNWMwY3o5dlViMG5xM1FhNk1zUTZnRXQ3WkpTSktV?=
 =?utf-8?B?bnl5SFNEbFZhUmtaU3VGSkJjeFBOZDZBWExINmV3YVJQV2EzUjNDaGQxQTFM?=
 =?utf-8?B?SWdmRFlqM21Ua2t2cEJYWDBlbkFrVEFINnVzbkJXWEd2YXhVNlhRUCsrSnFi?=
 =?utf-8?B?b1UxdTFQc1RkKzVqeFBZQm1Mb1FFYVZCbXV4YzlhclhDaXZmdGZsdlVZU3U2?=
 =?utf-8?B?UU81N0tSWkNtclNseTNPNlZxY3BLVlF1akV6bDNBcjJhVzBJSnAyaHN4SHcr?=
 =?utf-8?Q?oZLsvp9MRe2i4oclXI?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ce97f09-791d-4630-032f-08df5bafa711
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:29.2370
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6fNY/7Gdc0C+ctK17oSrX7E0m//3/BdAqvYt2GgaNOovwUJLJIpLAcQKasVlT9fQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859

PG_folio is used to mark every page of a rmappable folio, except hugetlb
folios. hugetlb folios have their own rmap handling code, so PG_folio is
not set to keep the code separate from normal rmap code.

For PG_folio accessors, only PageFolio() and __SetPageFolio() are added,
since PG_folio is only set at folio allocation/initialization time and
cleared via ->flags.f directly when the folio is freed to buddy. For folio,
folio_test_rmappable() is added instead of folio_test_folio() to avoid
confusion.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Hildenbrand <david@kernel.org>
To: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 include/linux/page-flags.h | 22 +++++++++++++++++++++-
 mm/huge_memory.c           |  1 +
 mm/internal.h              | 11 +++++++++--
 3 files changed, 31 insertions(+), 3 deletions(-)

diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index 0da1f1ec2e230..0abc933fdb45b 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -101,7 +101,7 @@ enum pageflags {
 	PG_owner_2,		/* Owner use. If pagecache, fs may use */
 	PG_arch_1,
 	PG_reserved,
-	PG_folio,		/* Do not use: reserved for folio identification */
+	PG_folio,		/* Page belongs to an rmappable folio */
 	PG_private_2,		/* If pagecache, has fs aux data */
 	PG_reclaim,		/* To be reclaimed asap */
 	PG_swapbacked,		/* Page is backed by RAM/swap */
@@ -571,6 +571,26 @@ FOLIO_FLAG(swapbacked, FOLIO_HEAD_PAGE)
 	__FOLIO_CLEAR_FLAG(swapbacked, FOLIO_HEAD_PAGE)
 	__FOLIO_SET_FLAG(swapbacked, FOLIO_HEAD_PAGE)
 
+/*
+ * PG_folio is set on every page of a non-hugetlb rmappable folio at folio
+ * allocation/initialization and cleared when freed to buddy allocator.
+ * hugetlb folios and zero folios (order-0 or huge) do not have it.
+ */
+static __always_inline bool PageFolio(const struct page *page)
+{
+	return test_bit(PG_folio, &PF_ANY(page, 0)->flags.f);
+}
+
+static __always_inline void __SetPageFolio(struct page *page)
+{
+	__set_bit(PG_folio, &PF_ANY(page, 1)->flags.f);
+}
+
+static __always_inline bool folio_test_rmappable(const struct folio *folio)
+{
+	return test_bit(PG_folio, const_folio_flags(folio, FOLIO_HEAD_PAGE));
+}
+
 /*
  * Private page markings that may be used by the filesystem that owns the page
  * for its own purposes.
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 9bb4b7bb37ef8..dfa0ad8f524be 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3861,6 +3861,7 @@ static void __split_folio_to_order(struct folio *folio, int old_order,
 		 */
 		new_flags.f |= data_race(folio->flags.f) &
 				((1L << PG_referenced) |
+				 (1L << PG_folio) |
 				 (1L << PG_swapbacked) |
 				 (1L << PG_swapcache) |
 				 (1L << PG_mlocked) |
diff --git a/mm/internal.h b/mm/internal.h
index 23c6b6d19b6af..eba5cff203763 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -822,8 +822,15 @@ static inline struct folio *page_rmappable_folio(struct page *page)
 {
 	struct folio *folio = (struct folio *)page;
 
-	if (folio && folio_test_large(folio))
-		folio_set_large_rmappable(folio);
+	if (folio) {
+		int i;
+
+		for (i = 0; i < folio_nr_pages(folio); i++)
+			__SetPageFolio(folio_page(folio, i));
+
+		if (folio_test_large(folio))
+			folio_set_large_rmappable(folio);
+	}
 	return folio;
 }
 

-- 
2.53.0

