Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136224;
	b=e7YRcQUv6OhgTE0B1Zl7C6du5Gv5y+6igLezf7R4WwirE5Bi60c5Q5Gz2TsRuXYACFiO
	 qaT57GewfWwoZyh+5RSqFXqDUGIJs84qO4bQBYCO7aHp5vGcVdyESNuyhoK/6eVEEG1yB
	 PC8mmv3JLhAb6K0oNqDHmwd9cqQAcgBT+ZuEnuXNd9PJEBu+w4IJLus5v1lDWAJqlBhyS
	 wlo4kYaJq2wtsRx13lmNXjYLaXN8YKrL0V5+wkZEvXTtqwTZBceTLftcLrQ9QKVDyXtAm
	 huFrtPz8m9APbMDTk2p0QBUerC1ec9di8wAQ9d05o9I14jJ4F19+ZgWpLiIMlodFyow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136224;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=mQ+SL6oG21ZNPq1nICQ87BRRRwfaFyWIH/KTA9kwEno=;
	b=aG8Fr4sBQtLjtPfZl1ljzL9bkGOSfdHnAmI1XEd6Hz4T9xcZddZe6Gwmm87UgGG83Pb5
	 /F4I1cXAn7MasaHVBp3+oA3w9+KG0xxeWNLb2Z99iX8az/rB7v329ihVn2G2KqgKePIsu
	 MPo6Tlc3Ftzu7TM13i6nPsfuK7DIlaKBCpslJvP2H0eU/g5bJ889LvSFg2+tbwV/7k9w/
	 n9Prh4eH6LkNNvhJPG/xZyZOeI2eqq3Dh5REOpTXiu7/kTx3Pqtl5f0xi7de9EtBQY4iQ
	 0J3nGR/K26O52g0HIdHtTggA+yp8D/qwdXYz4vFeU/Sm/4IFRkX2dRYFAx9cdzA9sQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=LA0C+Nzg;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C87606A31A;
	Tue,  1 Dec 2026 14:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C87606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=LA0C+Nzg
Received: from omf09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EE2971A0DBD;
	Tue,  1 Dec 2026 14:43:40 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf09.hostedemail.com (Postfix) with ESMTPA id B849720025;
	Tue,  1 Dec 2026 14:43:36 +0000 (UTC)
Date: Tue, 1 Dec 2026 09:43:35 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Christoph Hellwig <hch@infradead.org>
Cc: Peng Huang <penghuang@google.com>, Peter Zijlstra
 <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Will Deacon
 <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli
 <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>,
 Waiman Long <longman@redhat.com>, Dietmar Eggemann
 <dietmar.eggemann@arm.com>, Ben Segall <bsegall@google.com>, Mel Gorman
 <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek
 Nayak <kprateek.nayak@amd.com>, John Stultz <jstultz@google.com>, Suren
 Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, David Sterba <dsterba@suse.com>, Chris Mason
 <mason@kernel.org>, linux-btrfs@vger.kernel.org
Subject: Re: [RFC PATCH v2 2/6] btrfs: untrack i_rwsem before io_uring
 encoded read completion
Message-ID: <20261201094335.4d57a022@gandalf.local.home>
In-Reply-To: <aw6IE7NugiMw2-ws@infradead.org>
References: <20261201062738.1047159-1-penghuang@google.com>
	<20261201062738.1047159-3-penghuang@google.com>
	<aw6IE7NugiMw2-ws@infradead.org>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: B849720025
X-Stat-Signature: w66pmq3diyme7xpm5ef3puhfi4jtg4dx
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18oLumbvxEOYa8OOu535c7Fa/5qHKkATiQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=mQ+SL6oG21ZNPq1nICQ87BRRRwfaFyWIH/KTA9kwEno=; b=LA0C+NzgBmOIifF1izhkT9y28Ay3I1MdgSLknGRf6usH55K6uqjDU+7XhnIBv7sGXESMPvqDVYqSBUgHYDlkKVmksuyGE1qrl5to5JNR9uLTfXYaJlKrUfmT91u5zgFMDG6aBN6IJ2tuMVokVruqfo13BRTnmLwSJajoZohY0zk=
X-HE-Tag: 1796136216-245768
X-HE-Meta: U2FsdGVkX18+pmInt5w6/YEYx0ugMZwWHmlZeQFiyi15HDSSV0YcZQfytFjGO5RG/4z7gnvu+0Yb87v77s6dd/kR3/PNOcD6ntcuwVftZMVAcLfPxxu/wCbFOR9+iTwA2hwd0YO/GmotWitUIxeA0ikyepfcMlZ/7wv5/k1RCScr3A5boMYfjALGDa0xobsWxOOIi0R04YED5FCGp34x5cDRe0LT+xb+c1aOnA9BVbyXvp8DaFscRj7NvZoc+IsC8v51gXQgdVAZlPcB0ay/2IUq5YQYvnK2HVCh9pSWRXYNWl1JYI4NiD0hUzKqWkfbnfXPQlzpw/I4kqp6AqBmlh5VBF30DzWIIjw2PpNHyXchJ8y4aHTCf7oOA2PL2/J6

On Tue, 1 Dec 2026 00:40:51 -0800
Christoph Hellwig <hch@infradead.org> wrote:

> I only see patch 2 on the btrfs list, so something got really messed up
> in your patch sending.

b4 and lore is your friend ;-)

/me ignores anything where I'm blasted with a patch series where I only
care about the one patch that affect me. I don't have time to read the rest.
If I want to know more, I use b4 and/or lore. It's really simple to use.

-- Steve
