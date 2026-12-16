Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451422;
	b=CUgUQ/F+Oh0IBY1XpAW9ERZz6X/iBk9lBvUNApARpDt+OjcsnD/TlbSqtZegpLVOfFEO
	 hJhg9XrbkTjZw0faktRjght+GQI1uvEZ5J+jbk78Odt78sZzeADUbKNKBRdxD1juOLFwM
	 KFZSHe3lC1xlhX7qg6C9fgXHJ/NKTiFJgsOS/bs1bUKWqXLsPvBeG8wjD7UWFzPdKO73W
	 aVYZVXGFb44ZXN52V7o+pDyfEg/BUveSM4pI49jaDg74fhkDPkjT7ikm2GyIfQrY2jM7I
	 +gIRskB4wOm1ym9qFTICC7DRkfWW+Jl4NW51B+KPPAFqQ6CkuSEiXD/fJYYh/BRPu5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451422;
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
	bh=aUjzEizqCibW70t2pHfFT5M6jUa8e/TG4+IhfTndfnw=;
	b=DQX3tYbwF0Jv6Jeo/LtE65PeX0ahCXCU8LO2Zx3rY69l/ehdIUrZbofsgKNVEBdDX8Op
	 dNzqHthfsFyjq9vBSvWnaw74feXPvRxlY4Wta7TG3/+DW+Ox6ByTDwiEhofJhbPgOMgwC
	 lSN+flLHS6oVP1wRgZyDnJxDjgwUgchFVXIeTBETkOb7DNNZUqLW5RixjgID88GBdnEU1
	 zsjmafUKdSex0bqE0AIXDq9Y5h+421+9kmi7DybUafVKxQDl6iC/xTG1yANXnF8jOhP+u
	 akOiljQCMk+pphw0CcZmIl3uE7ggaRKvB3X+ql9RfjFqik55Hb1lg/QE2Do1cNCgH8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mIaS8ETu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.12
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010012.outbound.protection.outlook.com [52.101.46.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B58606C6F1;
	Wed, 16 Dec 2026 20:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4B58606C6F1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mIaS8ETu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mW+myEhO/a0dnTeGioOrVdhnRArfYh7Qq/TFV6XujvsLJDKQ2eY6422HF+qdXihNmympAOTHI6rFxu6UMVywxfguIN92eCh8UeVsL7624R6NkR79r5ZMqF1ffd+QAMRkbtdYirTNuThKXZp5gX82I6KKs4oMdIUvJ1ZIuFLIc26z0yDS1nK4cmfZhNE6eIDrvnum09m7Zuke9KgRrBEVoVddQvXWx7MzAn269CzWPxD+ghG5UjeLxaJ+OkOpKicWzJqjMFYFQ/m6oDH+Bhdi5nEw0zVvPNqpcKTZ3I6qebgualt+hdW0CePJ5wGreZMolYxpseLhIwwXPc9Y/gOrNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aUjzEizqCibW70t2pHfFT5M6jUa8e/TG4+IhfTndfnw=;
 b=rvhiJsqjj06M3O2MPJ0WPe0MYEHILop6NVy17eMl190fExJrP8PJw6a4xZgfcdCOM2dtff78QGsrYXehag1K4txMObXe7KjIgn140gk+ghcEWq7AYiOK+NYGpgapEzrpVr8LwdXMfuuEctCc4r5JMx3VHsTueUca7WNf0O3RoDsgoiKw5MeyWftsA62E3Sqis+jhkwjZxW9/noMU8UcS4fIzxVl2wV/ArQqTctuiGIPWSVzq/KnnDoj9uUZriW4p2UcNXJ9fDFTd6+RxoCYyUSnuE8/ge+qnRwpDPN2PVM/HPDX23IutkGp8P960ikEMU1dh8iX3Y549ve58KKcG3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aUjzEizqCibW70t2pHfFT5M6jUa8e/TG4+IhfTndfnw=;
 b=mIaS8ETumuNuFYVCYVFyBEbyChwlvM6WeJ/Nca0l8GUYMk5IgfFprFIZrl+wtTmxdq58CW8bcL1rbx6ecFBCxETjVLqqdf7afUJZngS3G6qRVlFEywWGl8sHquZQqHLjkYX9o3sB07lNquvT+MaMxkqQiA6et9OF42vIncQx7V+Tq2fzVZiASpFoKCmJ8ux7IwJmpT9GrndzJjCSsGloBr5W+Wc2NxxCfDuuKAm8hdF8HryhZ3967FxtAVmtA/eY7hCZN9rYsHFIyPX9fIz5Q0nLZOBpnsoCyYOOggynUP4zpxztaoNtQjnO2pVHf5mNcOZnAkosL1O6zOLWYvgvsw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:28 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:28 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:03 -0500
Subject: [PATCH for 7.6 12/26] mm/compaction,migrate: do not mark
 movable_ops destination pages rmappable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-12-ee31b3b253a3@nvidia.com>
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
X-ClientProxiedBy: YQ1P288CA0019.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:9e::24) To DS7PR12MB8371.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 63ad0833-43f7-4d20-2750-08df5bafa606
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|6133799003|261009223027099003|22082099003|18002099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ag9mSISpZuWO7xQH585fRlXy9eAIt8+AnO0ZLlHR2jtsA1GzuI2YE+8wpEWkSQ7P6whFtYODxeueBOg7EByy4Eufn30oHjcu/g+gfP2lu6Ozs2Yktx3suwsQmpw0xzv4ij0nYl6q1d8rI/0/1oVjvATduWF2leQJStxSY4llcsgWKBDHshtbbx/9fpd+YgnTTRtnPOnZU3FYjLtunA2ybIkPAZwA9ZaJtQR4nxZwWWQkH4Exb3eAvhZahADDvfBIKoXYkhdoMTFjM0Nn7Rz39j+hcvP3YcCgcB4UAoH/6Zk6dhflk0GATgMfX2cGR3KnKpl4DhcK4n1ZDAzqb820gjUHx9+MMNLGgTqR6Hf7lC05xIozy/SY53rAc6YIgONdEUBl9lMT5tLU2UmfyEn8skeM8Pbe/pu2E8MyxWg8BbouQvBHPbwt2SFsly11Ml65Y9+DaPYixoJ+Q1G+dUHOV64o4QaCJqphlHEVf3lxhtnj385t0lttQVbAnrWILBJoegGvuAa0exqaKsrt3gxKWvAuWEEsbrulJmomR+Fm/0Mj0QoQfAhdzQa+v2ZBcsfVXLWfUTQeJgxvoVGueMnRn3Iuw43yK31gXY18NgJUQbAP/OI0U0i8U3b0LsB4zNRgcw4nbNOK4ctLA0Fn3k8HodCjnoeRbit084ZpBONSeEA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aHViL3EwaFpNc0VQVFFSbG5oMHh2aytKUWtXZ1dVbUdTa0hVQk9rTkhweGFl?=
 =?utf-8?B?cFZxQ2xVZ3NTeTQ1UTR2THdla1VBa2pxNDI5U0dUTm9rdUx6TC9qSlhzdTZQ?=
 =?utf-8?B?UUFobTFKK1hpZ1RJNzZtRjA1b0pGS2dnU0gwNVBnaDY4NmtCK25DTUhXTUpN?=
 =?utf-8?B?OHhjUHFrc3paalpwMnhpUm43V0NMOTFqa0RpM25vb1FHdmU4a2h3bUFmNnZ3?=
 =?utf-8?B?bUovRGJPMkpUWm4vRnMvQytId2N2WTlsNFMreWFreVNVcEkyM3laNHhtSWpx?=
 =?utf-8?B?NU1ic1lLazBXWW5vZmpTbktuL2hMa240cFYvVEhLdnM0djY0U2Ivc3lkTTMz?=
 =?utf-8?B?ZnNpeXFlVTlpVUx5VGhxT1lISkdPNGpjZ25PanVYbGpoR0k3SmZ1cTg0SnBR?=
 =?utf-8?B?aFQ5Z0U5ZTRTMHpmSVExSFh4eDA4QmxORkxkeHFuZXRBbEVwcStRcnNnK3Fy?=
 =?utf-8?B?dDVqMHVnYU95ckFzbVRwRFJMR0RSczFNUFhSYU9tNHpPaHBWb0xaTWFBTHBZ?=
 =?utf-8?B?K2ZiMm8xU0VMcml6VW5zYkJGVGJ5c2VqTU96bS8vVTIrM1I5K2xvdzJIZWNU?=
 =?utf-8?B?cnpaVzhrbHp2SEpkVkg2Y2l4dC8yQUgybGVPN2VDS1BSblR1YzZVS0RISEdq?=
 =?utf-8?B?YUxXVG55RE9tc3hhUGgvUUQveld3TVBRNnlXNDVyNGxGZmJDaUZUQ3lDR3po?=
 =?utf-8?B?NnN1b3IwRVh5S0FXdmR2b0xBZEJhN2RPQjIrYlExcWc0b1d5ZmtoVVVyTkkw?=
 =?utf-8?B?TTJidEJkb0xzcktUd0xyRGovZ1l2SHJKVFlrKzRHcENMb1FnVUQ0UUVER2ZH?=
 =?utf-8?B?Nzhwc0owZUhrNWFjZ3hGbmh3L0VYc2h2N1VzSTFGVnBkNHY4cEtZSGNpSDRO?=
 =?utf-8?B?V0RUYSszNWc3d21iZThvRjZYZFdScWJuNTFtWDJyWlhPdjhrcDV0OHU5ZW5U?=
 =?utf-8?B?aFdtRVR5cys5UW11eXRIdy93ZHo4QUp2dGtKamR6M1F2RnJrQUh2RFZlc1JI?=
 =?utf-8?B?MzRTM0dFc0ZWdXpiU2FXRDNjYnRlRWdUMm1PQUZUd0xIWERHRDVzZit6Q1VX?=
 =?utf-8?B?cmMreUQxbTlBM0Q5V01mQXpIdUI0T3NkcUpoV0RNSFpUeWlhZnhCMENzNG1V?=
 =?utf-8?B?cG5NTVltNjdkVnVZWDZzZGVLTnNnUWtmNnd3a1gzMDVxdHUrekFwRVBsRnVC?=
 =?utf-8?B?VnFiTWN3V0hySVdxakQ3eFgrMXpTVkQ3cVJFbG9iS2l5R2liTUZXQ3h1YmRx?=
 =?utf-8?B?cWIrVEZjMVRVWXJsSWUwbmwvRWloMmNEV2h2Y0NScnZJdzN6M2dzNTlSTjR4?=
 =?utf-8?B?MTRDbThQV0JhRlZHTTI5dVdoOENJMU40QUVSU3pkc2lha1R4d2poQWdMYnR0?=
 =?utf-8?B?UEZxU1NScktvN0t5ZHRUY3NWaTZpdStYL3d6bFhCUzNHQ0JCMFBhRHVtdkdL?=
 =?utf-8?B?cC9aZWRmVkhTVm9wZGVjaEI4WEFydGNYT29nUGlWVkZpNEZ6aTJvbjQxN3Zp?=
 =?utf-8?B?L2JROHZySzNuQlprYnBiVjdVbHNBWEY4S0l2UjIzOWNrWHlYc2EvSGx0UXg3?=
 =?utf-8?B?U3paZE5aVGZqQTArZktjeGQvY1NHZ1ErR0ptUGNWWktmaGFEZUg3TDdvUkxv?=
 =?utf-8?B?ckRPamJUNFVIRHlQZlNlWmJUMDVma056cVRXYTJqVXRFaXJ2N1drMXNIdW13?=
 =?utf-8?B?U0kweXUySXZvWXpwNEhCREdWenlWckxaUzFYYVFtVmZ1UnpxS2tNZUZKdzdh?=
 =?utf-8?B?L0dLUmluY1pQL1ZqZ2hJdnJFNFdYRVpHV3VkZXRGZWo5aXZvUzJpanV4d2pG?=
 =?utf-8?B?M3lVNWE5WTk1WHo0L1IxNmU5N1JZS2FwaXkzdFFhUkpkcE95dlNuOWN0N2th?=
 =?utf-8?B?WFkxakdWUUxHeThOczBEV2FzL1YrUFlzVVdDNFYyVlhOWnNLOEkvUG4rVlJ0?=
 =?utf-8?B?K2xjTk1remt2TnhGZFQ3Mzc1dTFjSXdCWDhITHpwK0Z5dEx6cU45bTZyb1Vu?=
 =?utf-8?B?dGUxS1VEUHBEU2l5Y05nY2NINTlyYml2VmFXSmJPUlA5eUhGOFMwY3ZIbnZ1?=
 =?utf-8?B?K25wdDh3SWNHQVZtczNRZ3p5anBBVWtzRnpWMDZmMmoyYWgwSmRsT0JOK1R4?=
 =?utf-8?B?RmpZVXlXK0ZpREhDdTJycXdQaXlkSFFLaU1ZN2NhRU5rZ21QL21vaG9NSFlw?=
 =?utf-8?B?T1p5SjNPUFowVm0yWUNJS2RQNi9EMjA1ZWh6TUtmMkd5KzV4bVp3UnhyK1dX?=
 =?utf-8?B?dUhjK21WZUF2d1BlYWhaeHJydHZBc01nbmc5bDFjelkxU2cyN2kzbFZCOFlG?=
 =?utf-8?Q?FQYukyZQTzt60V4Sku?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63ad0833-43f7-4d20-2750-08df5bafa606
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:27.4611
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hECleZx6/N2LyNzPwlAS6Kt9Ir8M/etGvFh5egAxEeXNlJ9m+X91UqYpM7UINb0d
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859

During migration, destination pages for movable_ops pages are allocated
using folio allocation functions, which mark them rmappable even though
movable_ops pages are not rmappable folios. Fix it by checking the source
page and using the page allocation helper (converting to struct folio *
via page_folio() without marking it rmappable).

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Vlastimil Babka <vbabka@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>
To: Andrew Morton <akpm@linux-foundation.org>
To: David Hildenbrand <david@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Brendan Jackman <brendan.jackman@linux.dev>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Gregory Price <gourry@gourry.net>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/compaction.c | 6 ++++++
 mm/migrate.c    | 7 +++++++
 2 files changed, 13 insertions(+)

diff --git a/mm/compaction.c b/mm/compaction.c
index a1dad032fdb36..571ab64177ba3 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1892,6 +1892,12 @@ static struct folio *compaction_alloc_noprof(struct folio *src, unsigned long da
 		prep_compound_page(&dst->page, order);
 	cc->nr_freepages -= 1 << order;
 	cc->nr_migratepages -= 1 << order;
+
+	if (page_has_movable_ops(&src->page)) {
+		set_page_refcounted(&dst->page);
+		return page_folio(&dst->page);
+	}
+
 	return page_rmappable_folio_unfreeze(&dst->page);
 }
 
diff --git a/mm/migrate.c b/mm/migrate.c
index da41c092b19ae..db25810094004 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2342,6 +2342,13 @@ struct folio *alloc_migration_target(struct folio *src, unsigned long private)
 	if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
 		gfp_mask |= __GFP_HIGHMEM;
 
+	if (page_has_movable_ops(folio_page(src, 0))) {
+		struct page *page = __alloc_pages(gfp_mask, order, nid,
+						  mtc->nmask, ALLOC_DEFAULT);
+
+		return page ? page_folio(page) : NULL;
+	}
+
 	return __folio_alloc(gfp_mask, order, nid, mtc->nmask);
 }
 

-- 
2.53.0

