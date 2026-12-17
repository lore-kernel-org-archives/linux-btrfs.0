Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797480208;
	b=pEj2V1SaNXgID6xKxGikJb2FITua2Yie30M/boLut7jlPXc1ug+XQc2PTTRhXn8FVd+k
	 H1vfKt5SunIPWtH1She+19DRpI+NdZFLDt8ybTTtZvzc/wMfb0GKHV0ElvOXTGQutUiQT
	 MiXtk3N1vEpLqH81OnBSepIaluLamMdptIRaH3hhhB2zhegLMOtPS4+V/L6K70EEvVOfV
	 h+QMc+yu7tasA3CucOGRoFmUxXFw3eIFvKCcFgB0DqmiBmuVqGmZF86qWwpH6j+h/Zt4B
	 U4DPM7Sc78/6BMeweYh2KbCRnkL91XWuA9kyIGuL+neVBFOta5Y96E0BimI3N57uPaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480208;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=yd8BlDTxs+owQ1h1S9rtnNsILHu8HZefEMuDCrPIj+I=;
	b=PPSHoYQ66WeKv+q8LxIbRYeCmxwcKqaDMF0fFE7LnDcyb+7uS9sDq/ouJtJOYndP93qc
	 CFBWu4No8D06vXJycXJulLXAL29M1Bb0OQd9sALCj3cU/kIvHsL05n0AHnTmqsckoQ8tR
	 YisMBlR8/+h/AoFkC01O0nMojDmay5uO2J3mQEZhs8b6fDfEkTG4fFcFq2cMpI+XAHLo5
	 oyy8OJmT7j0O4Y0g1+xLFaEVVTYWhHXClp2ZA+wMIjsPGpkbE6eeeQSOi2Lu69vHACqOo
	 kBCEINCTd8tXDv3qhqEY1g3XX3j5PrfYNVIB8ya51zoq2GDaU09A4OKI84r0X5sUCoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mW2kqKyY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.60
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010060.outbound.protection.outlook.com [52.101.46.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7578D606A31D;
	Thu, 17 Dec 2026 04:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7578D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mW2kqKyY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zQdKmWOViiYf0N9TvRkpGvJtdczDQYTRJEtdwuJfkKcPjdyZP2Q43C/Rlc/mn1HVqz9n+llQgmLCb/zpK6PNEb9OC0TBizqVUJJFkL/rr2mP3qvTY7Nb48Yofdha8nEwMQql4+ZzPo8VH7yiTTHuN3+cwL1h15W/AS1/jIfjL8Vjagw09bR4BQAu/JoVjD/L69G5/ZPYtxNc+Ambdq9VNJgJBj8bg+iAt398joslu+Y/jsQWxMtq2dEIZPQcHBme4RYJ3+FwNIPh+H79NWmOxb1RUIngbqo/19pwiNeYjMUWvvU07iKY6e1mtGuUe/WEnszRMIJnSKQYe4lJTn/rVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yd8BlDTxs+owQ1h1S9rtnNsILHu8HZefEMuDCrPIj+I=;
 b=dCUAhzrUJZ8yId9Q64vhLdP9jXI7xJhoQXht/j8Wmq1G4GjEgkhPvFBeRSJfyB2GZSIrsf64jLQ+I6dy+uQ/Lwrhn3YCUECfI9cWrcGqDVymOj5POSCe7KExTB1YrO0fPhpJtzMV4MjvwBRkedNEl7m2OkGpgHrwxr70EmDRUeyWAQNcWzFOiugVm1FRPZ2fuOJWGJo3oasrr5RFHE8YfRD4oQkMOCvKtd2aXNhuJ+JXX0Y3mp7ZJ8mizSWDfKxLqfsUeESgzHJIePD34qovY0Ae862QHsxHz+y5kx9deH/B/IAHWAjxr+Y8f/hmyFz7WTYEDvcKXgKfflvXv7ICJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yd8BlDTxs+owQ1h1S9rtnNsILHu8HZefEMuDCrPIj+I=;
 b=mW2kqKyY7djVcgIf1w1WTUbUSo1AhpTfvqjZ7isMVLC//sG31TMfd2/pzpisxtJcII9Uy01QBRlLE6AwZFXztVEe7Ijfk+RWZv3IUSzCPAAwKcG/TQ3OD0OxpmSKpLIa+dfxXzUofJ5FINu/uLGRzlSkjPbCvuoJu8TXi32Q5qy2gFwTIKCP5TPZ+O9hLxi+ewAhl8w+DrLhnR5jb/S1KRYQ/tG8T9SrijRsfVZc5EJNfJg7ia1xaZR9Pdu1knuA/g5IBm4ycQpDEjjhtnMe3jK+UCrVwaoW0+xBJCyX4/985pVi5I/yqzxXLDXUsgDRShv/ARLqFBh1t4CxdhHp7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by IA3PR12MB807852.namprd12.prod.outlook.com (2603:10b6:208:715::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 04:03:22 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 04:03:21 +0000
From: Zi Yan <ziy@nvidia.com>
To: Muchun Song <muchun.song@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>, Oscar Salvador <osalvador@suse.de>,
 Alistair Popple <apopple@nvidia.com>, Balbir Singh <balbirs@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Usama Arif <usama.arif@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, linux-sh@vger.kernel.org,
 linux-doc@vger.kernel.org, Phillip Lougher <phillip@squashfs.org.uk>,
 Pratyush Yadav <pratyush@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Dan Williams <djbw@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
Date: Wed, 16 Dec 2026 23:03:17 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <4857F316-E9B3-406E-83AA-4A1155890D09@nvidia.com>
In-Reply-To: <0F796BAD-D4C2-4857-BCAE-B134D5E780BB@linux.dev>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <0F796BAD-D4C2-4857-BCAE-B134D5E780BB@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR11CA0016.namprd11.prod.outlook.com
 (2603:10b6:208:23b::21) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|IA3PR12MB807852:EE_
X-MS-Office365-Filtering-Correlation-Id: c5cbe5f5-a06f-4643-e2bb-08df5bf2b0a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|366016|23010399003|376014|11063799006|4143699003|56012099006|261009223027099003|18002099003|22082099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Ew9ywv1M08goR9Mg67cpVka2bw5v7LNOndxHYOpf+uHr3asjeM+FiLw4rE5w3N53QTEGQYkDt+D2KQ/A/skDDJI59nxGOEYFwVEEYTVSo926qQ4o4hJMHxFV5D7DL/vRifrDg7gmizAciVz2q+o3C7piZ/igYZaTsdmTE3B4hMkB/l0otUQKE/iS1pfWT0Bt/2e+wqRzlNWzOMwUXQi9ZJ21oNLoNh7EoCENdOcjZnMwW5/93jeV1XmMh2+SvjnxyawxqEyH/YXAaS/XprOWG430vWj1w7GFwtEay27l9waBQSXfIFUTaMT8X9JIJWPZfZiP1DKhp5lKhtd4TdGWLeWBlnbYk3lJe7RhCyYcEJn194Y8wAmQNyBH/CM+MTm4qX/VQXyrGiNYviN6qye1h69bPhsdl/lc4KBIE6l8QIa080sHOkB2unkRJEZtbFB+LXWhLO9nZmhNVblzA8dzNSYDTatkK/Ii3XhuAgXGzQDkLz2wI9XGEVp238BstrHbuazDcg/2F83QhKBNZDiRrY5z0Zr5hKlA563gqJkK03g7tGl1PCahMuJET7mk7l/fp7MJny9JIWyJzaMu2LSJr89MdhOIVGCy4PPNUIHaMxWhx9PruzYe/4jm04JsV5rVeLBnXCJ806MSVTOxzDbeEe6ALS1v15ZjoJoH5mrzjdQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(366016)(23010399003)(376014)(11063799006)(4143699003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MU1iU0hlZ3ZxbCtoNjcrcFYxNjdkNG5XcTlqWTVTeDFKVEdwMkFSZDJTclJI?=
 =?utf-8?B?aDVkb0srNkMwMzF5S3FUY2pKMFk5T3Era3dUaDJtcU1HK3hwMGVramxEZjRa?=
 =?utf-8?B?VGRDSEN3djdOSVV4Y2RSV01oeTA1OGZQY3I5SWJPTFV4Qm1oUzdFMERlNHEw?=
 =?utf-8?B?bERZNHprYW91V0tqeW9IWFBEeGVVYnBCcU1PZHVxeWVDZmVOR2d0blNlcFVh?=
 =?utf-8?B?TVZ3LzlZNWZrR0NBLy92ME1QbmMwR1dRSDFEMFByMzN5LzVyN3EycFpIOTZ3?=
 =?utf-8?B?MWxLYmFjd1N1ZWQ0K3M3Y0JONWpMWlIyNnFNK1RNRWVQdzNPRVFEUlhJWGNl?=
 =?utf-8?B?WHNWMHM5UHdDTGFwK2VSNVE4d1FCaWxCdkx4ckRKOVRzbVIzZkluajNVVkp6?=
 =?utf-8?B?SDN0TWhscW02bURVTTQ1T0gvOTFZemxVK0ptT0xDT1JXeEdlMlBxR2pEZG5k?=
 =?utf-8?B?WDZZbDdZVk5xK1dFeUFIeFhkTXh5dU4xanFRbjFQMzBMN3pPb3NXL0QzME1Y?=
 =?utf-8?B?S0tOTS9UNmNseitsaTZDTnoyMzhET3pyYlk1dXZvSzlteE02RnlTeWNPZi9n?=
 =?utf-8?B?UlQ4cC8rL1hxM25LcldTM1NOWHlNSzZRZ2NWaG5YK2dIQTFpNUNPSmJNQ0RD?=
 =?utf-8?B?ZWJ2NHkwT1V4Z2JWSHpqNFlsL1pJVnZ5UHR1VHRBUEFHSldaQkQzSnJmY3Jh?=
 =?utf-8?B?UHlVUkVsNVFuaEdQS1NrVGR6RTgrUWQ0eTIwYXd2VmdFL1dCNEpiQkNTY3Nr?=
 =?utf-8?B?NzI0N2J1b29pdnh2eFI0aHplNWgxZzMwU1UrWHJ0bGt4TjhIem52NGRXYThB?=
 =?utf-8?B?ZnFFa05JSlFSZFYxc0h2ZlRyNkd1eFlZQ2xSakdnbnpVeFp3MVNyWElkdFUr?=
 =?utf-8?B?b3pIc0c5VVp4bWJpTlZ3Tzl1MkJnOHlXVm9mWEpUMkpVZnhDUmFnblY3WTFu?=
 =?utf-8?B?eFl5K2JTMkZaeTdEaEQzT21XemhxdWhscGJYN051eElJcnkxZ1FBOUJ0ZlZZ?=
 =?utf-8?B?SXo0SjZmZStjTzdwb0pzSkk0UDI5Ni93SG1QcERaWWNldEZrbTBUbDdaYXhq?=
 =?utf-8?B?OUpWY29RMi9nSXhreE1DbGhOdDI4Vzc5d1NlQnpMWW1zUnB1Qmg5NlJWOThK?=
 =?utf-8?B?Rk5UQWhWMGxrYjFZNVNjbTE2Ym12QzBzK3MxSjU1UTVJOTA0U04vTmVtNllE?=
 =?utf-8?B?U0Y4aXlCWHhuK0QvbElwMC9zaGlaZVFHTzNnTmd6cVk0VEg4M0d5c1ZWMUNW?=
 =?utf-8?B?ak1pS3dhbHlHQ3RzWXVQQ0Z3Z2JHQXgyQmxRVGJLQ3hSYWVvRHJVMnJ6MjVa?=
 =?utf-8?B?c0M2TDB4VEM0VXhoZ1BzVVBxdi9ZRjlmRHNrd0hmN3ZDaWNoYXdtMTVTWGI0?=
 =?utf-8?B?WWxKdmJLMW5ZRmQ5eVBFZmRINWVHZVdoNytLa0NIVFBWSnpGWGx0VG01MGVm?=
 =?utf-8?B?Z0h0V2NUcXdnclFTNXJzYnlLUzBkV2diblYvbUszTkRRZGpmV0pDQkF2UzlQ?=
 =?utf-8?B?VkRFODJwYTBwdWNCZ1Q3TzE4MGJpZzNpZUt6dVlQM09EbGE2em81Mldsa0E5?=
 =?utf-8?B?V1djY2hvQ0R0TXpmY0g0eUhleXlCU2gwbG9zc1hOOW1jaUYrWkZZWDUrWkhk?=
 =?utf-8?B?N3gwc2Z3dkZtRjhYKyt2dUs0b0NueHhkQ2pYekc3ci9HY1czcWdPU3ErZzdQ?=
 =?utf-8?B?alJ6SXB1S1pTWkhvZXFYdlgyNURjb0xaSElOQXhDOEhDeSttaE9GVUVtWVJV?=
 =?utf-8?B?NlcrOFNZeW96RnNWVy9nMUZxK3FEa2liM3o4SDF3d0tuYkdGNlROVCtNYkxQ?=
 =?utf-8?B?SlAzNFZJd29EYXJYak0vYlJYbzU4MDZvK3JpaG1NbHpGcXIybnptUGtKNkl6?=
 =?utf-8?B?TnZ5MkVsZ2p6SzdWaWFkS1lWWU5OMzNwOFBud0tqTjV5Q0tXMko3clVRSWpZ?=
 =?utf-8?B?QmhzZWpHMU1yN05vT2oxbWNLTzJ3ekZWWklIL3NheWVsaStucGswRFgyNVN1?=
 =?utf-8?B?ejVZT1NEVENQKzQ1ZTBlUDByVWlKMVVSRlNjd1F0bWNtODBjWnlQUVBRUnhu?=
 =?utf-8?B?aTJuVkN0L1VrUFlvZHNzaFlVSnZqUjBsVFdpZlRsNHVkNzlGNTNqaEVOeTZN?=
 =?utf-8?B?TC9ESDFMbEcvNVdDVUI5OEhzZlVHd3RXWnNjTzBhVGV4bHRMamFpdW5zZktZ?=
 =?utf-8?B?ZWNOMHVZVmxkR0JEUmxYWkkrNVBNN084NEZJNnpFNlJtUE5hVEtacEdrc0lE?=
 =?utf-8?B?Vm4zNlRwR2NJVWEza0E1WDRjME85RWVxZzhlZFRuSWd2bkdKODR6Vkx2UkUy?=
 =?utf-8?Q?wUzQAtO3/VVP3QmOAh?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5cbe5f5-a06f-4643-e2bb-08df5bf2b0a3
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 04:03:21.6080
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TqFnVYFR3bbis+85qdWupxwP6nOKrXXhQE009SYM419O1JfulOx2lLg05ifZrzJW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB807852

On 16 Dec 2026, at 22:20, Muchun Song wrote:

>> On Dec 17, 2026, at 04:02, Zi Yan <ziy@nvidia.com> wrote:
>>
>> This series uses the PG_folio page flag (reserved by commit b26c65bedbff4
>
> Hi Zi Yan,
>
> I'd like to understand the semantics of the PG_folio page flag, both
> currently and in the future.
>
> Judging by its name, my impression is that it marks whether a page (or
> a contiguous memory block) is part of a folio. I understand that's not
> what it does today — it seems more narrowly scoped. Is the intent that
> it will become a general "this page belongs to a folio" marker in the
> future, or will it remain a specialized flag for a specific subset of
> folios?

I want to clarify the definition of “folio” first. folio was added by
willy to represent a chunk of memory managed as a whole (order-0 or
compound pages), but as willy converted more and more struct page,
we discovered that the initial definition of folio is too broad and
wanted to limit it to only rmappable memory, i.e., anonymous memory
and pagecache memory and give other kinds of folio different names.
More details can be found at: https://kernelnewbies.org/MatthewWilcox/Memdescs.

To answer your question, PG_folio is going to identify rmappable memory
only. For other types of pages, we are planning to have different
structs for them. For example, we already have struct slab and
struct ptdesc, where the former can be a compound page. There will be
more struct page types coming.

>
>> "mm/page-flags: remove PG_private") to identify pages belonging to
>> non-hugetlb rmappable folios, and stops calling into rmap for user-mapped
>> non-folio pages (e.g., driver buffers mapped via vm_insert*(),
>> remap_vmalloc_range*(), or driver ->fault(), and vDSO).
>>
>> It is on top of mm-next-2026-12-16.
>>
>> It is almost the end of the year, but I would like to push this out, so
>> that people are aware of the fundamental changes in MM.
>>
>> Happy New Year! :)
>>
>> Background and design
>> =====================
>>
>> User-mapped driver/kernel pages have no anon_vma or page-cache mapping for
>> reverse-mapping walks; calling into rmap only maintains mapcount,
>> NR_FILE_MAPPED, and per-folio mlock state while preventing enforcing
>> rmappable-folio invariants in rmap (see the TODO in
>> __folio_rmap_sanity_checks() in the base tree).
>>
>> For ordinary buddy-allocated folios, PG_folio is set at allocation time in
>> page_rmappable_folio() on every page of a non-hugetlb rmappable folio
>
> This is really frustrating. HugeTLB is getting singled out for special
> treatment again. I haven't looked deeply into the code implementation, so
> I just wanted to ask: can't we really unify this?

It is the other way around. HugeTLB has its own code path in rmap code,
that is why it does not get PG_folio. HugeTLB even does not have
PG_large_rmappable set in current code base, so a lot more effort will
be required to bring PG_folio, which can be seen as PG_rmappable for
any order, to hugetlb.

There were discussions on removing hugetlb special code and merging hugetlb
into core-mm, but none got into real code changes. Adding PG_folio
to hugetlb in current code base would add more !folio_test_hugetlb()
checks in core-mm.

Why do you want hugetlb to get PG_folio?


Best Regards,
Yan, Zi
