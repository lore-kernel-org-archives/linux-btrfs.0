Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498801;
	b=qMSbf5CA45sbwJin1oQrCoSDJq/VGIgr9ZNsuNaXyPYE/6wjmlp8elAyWRD8N4BWtLuv
	 5QVawUzzygHJoak2aH0nReuVFKTTVY/SVY6LZIVnSGb5ZWpGs20skrtIVifUHl++GtP7Z
	 Q7Icwgu3wQ/a1qWLV3zpMBvcaI3oBlkWpnwJe3BEGH7FMnWHtov6TckKvl3qhhNNhnU5k
	 8o41LSbicxr23dYaW104miXuyLMjRvpuqGIBL+mGprcnjAgqCpMq9w5BkONFibM9vj3rT
	 sF6UQ/wiRZknE1z59GzV4p2Xi6HQX23PjqQId0hyaRnMRuwQIoRM0v0snxMwQYF/sjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498801;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=npDgGfoCRD7v1jThRA30oAr9yoMae2uSmiJsJiMgfhw=;
	b=WWyvyALk12o9C7GdbmmHktgyU7o7fSHUCDE1UR1nAa9tEyFMgQ2FGJdNd9LMmd+UIv1W
	 uKWgAY3aEdIjcvY1XeZVSBHa3WiK8EYKJJ/BZQAq0HlF2uhCp7ZGvUiEAFfR0xjYUJsxZ
	 vk3FXt19ZpUtEOsRpLxrkoPSshqk+DE4nfRVGV/Bf4o4Ost6R1ZY9rJRseMKROLwx0vDH
	 +JGkZZcAMNyrRM8GIezqO5OYxwAXzKUw3X/Vq2Qa9SzSFgWoXL8+2dGzNkX5FVvG9e5zP
	 uJ5B+ELgwkRxR+l2p9lZ02r962IBGUDdj1ILnsamMXlQLRepQPeSGjgrBir+Vx0CI7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Hg8FRTAm;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EFF606A329;
	Thu, 17 Dec 2026 09:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5EFF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Hg8FRTAm
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797498796; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=npDgGfoCRD7v1jThRA30oAr9yoMae2uSmiJsJiMgfhw=;
	b=Hg8FRTAmIK/Ud8j/6HyxyA0Wl0MdZm/7QSlSjiEPZ9FPdXbTdKJlwal1Fu/joumXK9ueuX8HvFyPoFU3gv1YCy62pH0mxnphwFPirOkWS2TNIZzh/brtz2qR1CpQ1LsoXkR1JshFM92QBGG9qdRD244NahUsVGbZclvQCrLRdTw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R691e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=fengwei_yin@linux.alibaba.com;NM=1;PH=DS;RN=87;SR=0;TI=SMTPD_---0XHbE8LX_1797498788;
Received: from U-V2QX163P-2032.local(mailfrom:fengwei_yin@linux.alibaba.com fp:SMTPD_---0XHbE8LX_1797498788 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 17:13:11 +0800
Date: Thu, 17 Dec 2026 17:13:07 +0800
From: YinFengwei <fengwei_yin@linux.alibaba.com>
To: Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Hugh Dickins <hughd@google.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Barry Song <baohua@kernel.org>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
	Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
	Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
	Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
	Matthew Brost <matthew.brost@intel.com>,
	Nico Pache <nico.pache@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
	Rakie Kim <rakie.kim@sk.com>, Rik van Riel <riel@surriel.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Usama Arif <usama.arif@linux.dev>,
	Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
	linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
	linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-mips@vger.kernel.org,
	linux-sh@vger.kernel.org, linux-doc@vger.kernel.org,
	Phillip Lougher <phillip@squashfs.org.uk>,
	Pratyush Yadav <pratyush@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Dan Williams <djbw@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Yoshinori Sato <ysato@users.sourceforge.jp>,
	Rich Felker <dalias@libc.org>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
Message-ID: <ayOno1uFQGmStsxV@U-V2QX163P-2032.local>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>

Hi,

On Wed, Dec 16, 2026 at 03:02:51PM -0500, Zi Yan wrote:
> This series uses the PG_folio page flag (reserved by commit b26c65bedbff4
> "mm/page-flags: remove PG_private") to identify pages belonging to
> non-hugetlb rmappable folios, and stops calling into rmap for user-mapped
> non-folio pages (e.g., driver buffers mapped via vm_insert*(),
> remap_vmalloc_range*(), or driver ->fault(), and vDSO).

For pages inserted via vm_insert_page(), memory_failure() can locate the mapping
task through rmap. Why are these pages being filtered out here? Thanks.

Regards
Yin, Fengwei

